From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sat, 04 Nov 2023 13:52:02 +0000
Message-ID: <265071.rc1382398762@nixpkgs.nixlore.dev>
In-Reply-To: <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382398762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -80,8 +80,11 @@ in
> [...]
>  
> -    systemd.services.matrix-sliding-sync = {
> -      after = lib.optional cfg.createDatabase "postgresql.service";
> +    systemd.services.matrix-sliding-sync = rec {
> +      after =
> +        lib.optional cfg.createDatabase "postgresql.service"
> +        ++ lib.optional config.services.matrix-synapse.enable "matrix-synapse.service";
> +      wants = after;

Don't you need `requires` to propagate a restart (that's how I understand your PR describe at least):

> [...] configures matrix-sliding-sync to automatically restart as the service fails if synapse is not reachable yet.

Also, did the service actually break? I cannot reproduce this, here are the logs from `matrix-sliding-sync.service` when doing a `systemctl restart matrix-synapse.target`:

```
Nov 04 13:44:50 soost syncv3[2172]: 13:44:50 WRN Poller: sync v2 poll returned temporary error error="DoSyncV2: response returned 502 Bad Gateway" code=502 device_id=YDVFFUECYG user_id=@ma27:nicht-so.sexy
Nov 04 13:44:50 soost syncv3[2172]: 13:44:50 WRN Poller: waiting before next poll device_id=YDVFFUECYG duration=3s fail-count=1 user_id=@ma27:nicht-so.sexy
```

In other words I'm not sure if this would be desirable.
