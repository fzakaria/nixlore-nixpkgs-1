From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Fri, 16 Aug 2024 22:54:53 +0000
Message-ID: <319772.rc1720432078@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1720431371@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1720431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720432078
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,158 @@
> [...]
> +          ];
> +          hardware = {
> +            nvidia-container-toolkit = {
> +              enable = true;
> +              package = pkgs.stdenv.mkDerivation {
> +                name = "nvidia-ctk-dummy";
> +                version = "1.0.0";
> +                phases = "installPhase";

There was a sentiment somewhere that overriding phases like that is not kosher
