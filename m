From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sun, 05 Nov 2023 16:45:05 +0000
Message-ID: <265071.rc1382608007@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382399815@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382399815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382608007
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

I'd say that 1s is OK (when starting up the proxy has to wait for synapse to be up anyways because of Wants= and I haven't even seen a single crash when restarting synapse itself).

This is a good step forward and an improvement over the previous state. If it turns out that this was too optimistic we can fix it later as well.
