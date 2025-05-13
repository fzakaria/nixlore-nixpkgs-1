From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Tue, 13 May 2025 01:39:34 +0000
Message-ID: <396399.c2874777335@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-2874777335
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL about `notify` service types.  no need for doing your own timing.  the previous oneshot type would not fail (without manually failing as in the previous commit)

`systemd.service(5)`
```man
TimeoutStartSec=
Configures the time to wait for start-up. If a daemon service does not signal start-up
completion within the configured time, the service will be considered failed and will be
shut down again.

<snip>

Defaults to DefaultTimeoutStartSec= set in the manager, except when Type=oneshot is used,
in which case the timeout is disabled by default (see systemd-system.conf(5)).
```
The case statement catches when in state `Starting`, and if there other things that are happening it will be more clear with the *) default catch
