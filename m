From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sun, 05 Nov 2023 20:45:03 +0000
Message-ID: <265071.rc1382643687@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382399815@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382399815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382643687
X-GitHub-Login: 999eagle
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

Changed to 1s
