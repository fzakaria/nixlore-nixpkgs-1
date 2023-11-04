From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sat, 04 Nov 2023 13:58:49 +0000
Message-ID: <265071.rc1382399815@nixpkgs.nixlore.dev>
In-Reply-To: <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382399815
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -90,6 +93,8 @@ in
>          ExecStart = lib.getExe cfg.package;
>          StateDirectory = "matrix-sliding-sync";
>          WorkingDirectory = "%S/matrix-sliding-sync";
> +        Restart = "on-failure";
> +        RestartSec = "5s";

With the default burst (5) and the default start limit interval (10s) this will never reach a failing state (see `systemd-system.conf(5)` for the global defaults and `systemd.unit(5)` for an explanantion), but will retry infinitely. I don't think that this is desirable since this effectively means that you need dedicated monitoring for this service (otherwise, checking if a unit reached the failing state was sufficient, but this won't be happening here AFAIU).

I don't have a strong opinion on whether to increase the StartLimitTimeoutSec or to decrease the restart sec here, but I'd prefer to have it implemented that way rather than having infinite retries. If somebody has an outstandingly slow Matrix setup which would regularly run into that timeout, I'd expect them to update the service's configuration anyways.
