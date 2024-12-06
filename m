From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/web-servers: remove "reload" services in favor of ACME postRun
Date: Fri, 06 Dec 2024 20:33:33 +0000
Message-ID: <362296.c2524123468@nixpkgs.nixlore.dev>
In-Reply-To: <362296@nixpkgs.nixlore.dev>
References: <362296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362296#issuecomment-2524123468
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a pretty important comment in the nginx implementation that has to be taken into account:

```
    # This service waits for all certificates to be available
    # before reloading nginx configuration.
```

We also have a `ConditionPathExists` which ensures that all certs for a configuration exist on disk before attempting reload. With `reloadTriggers` set on the web server itself, this creates an issue when adding new certs and vhosts to your configuration. `switch-to-configuration` will trigger reload immediately, and the acme-selfsigned.service may not have run yet, causing the reload + subsequent switch to fail. This is partly related to your comment on the nginx test.

Another problem is reload race conditions. Say you add 3 certs to your config, with concurrency limit of 2. There's a pretty high chance that you end up trying to reload before all certs exist, or that only one of the first 2 gets applied. A failure of the reloadServices currently causes the parent/calling service to fail also, which causes a nice headache for users.

There's no ideal solutions here. To summarise the options:
1. Reload on configuration switch, and risk non-existent files causing errors.
1. Reload as part of `acme...reloadServices` which has the same risks as no. 1
1. Delayed reload (current situation today) aggregated by a service.

Using a daemon service or alternative client would not necessarily solve any of this. There's always a conflict between when the self-signed certs are available and when the web server (or any service) can be reloaded. In conclusion, I don't think it's wise to remove the reload services.
