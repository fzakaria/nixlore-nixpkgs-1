From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.10.2 -> 0.10.5
Date: Sat, 25 May 2024 22:15:58 +0000
Message-ID: <305845.rc1614907323@nixpkgs.nixlore.dev>
In-Reply-To: <305845.rc1614893063@nixpkgs.nixlore.dev>
References: <305845@nixpkgs.nixlore.dev> <305845.rc1614893063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305845#discussion_r1614907323
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -206,4 +223,71 @@ rec {
> [...]
> +} // lib.optionalAttrs stdenv.isLinux {
> +  inherit arch-install-scripts;
> +  inherit dgoss;
> +  inherit rancid;
> +  inherit unix-privesc-check;
> +  inherit wgnord;
> +  inherit wsl-vpnkit;
> +  inherit zxfer;

Aware, but unless there's an eval performance difference I'd rather not for diff legibility reasons: 
- They'll change independently and may be able to move in/out of os-specific blocks, so a single-line inherit would be noisy. 
- I could break the single inherit up over many lines, but the semantics of a single-line diff to add or remove a package later won't be obvious without lots of context.
