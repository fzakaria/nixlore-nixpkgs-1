From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Failed to update prerender cache
Date: Wed, 14 Aug 2024 13:58:26 +0000
Message-ID: <328621.c2288835390@nixpkgs.nixlore.dev>
In-Reply-To: <328621@nixpkgs.nixlore.dev>
References: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621#issuecomment-2288835390
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just the `environmentFile` option being used slightly wrong. This option is specifically for Homepage's support for passing secrets/values (see https://gethomepage.dev/latest/installation/docker/#using-environment-secrets)

Notably:

> - Environment variables must start with HOMEPAGE_VAR_ or HOMEPAGE_FILE_
> - The value of env var HOMEPAGE_VAR_XXX will replace {{HOMEPAGE_VAR_XXX}} in any config
> - The value of env var HOMEPAGE_FILE_XXX must be a file path, the contents of which will be used to replace {{HOMEPAGE_FILE_XXX}} in any config

If you want to change arbitrary env vars, try modifying the systemd unit directly?

```nix
systemd.services.homepage-dashboard.serviceConfig.environmentFile = pkgs.writeText "homepage-dashboard-env" ''
  LOG_LEVEL=debug
'';
```

If that turns out to be the issue, maybe I'll try to clarify that point in the option description slightly.
