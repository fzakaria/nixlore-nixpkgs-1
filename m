From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 1.4.0 -> 1.4.3
Date: Sat, 24 Feb 2024 22:40:15 +0000
Message-ID: <291056.rc1501708634@nixpkgs.nixlore.dev>
In-Reply-To: <291056.patch.9eef6418f630@nixpkgs.nixlore.dev>
References: <291056@nixpkgs.nixlore.dev> <291056.patch.9eef6418f630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291056#discussion_r1501708634
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fend/default.nix b/pkgs/tools/misc/fend/default.nix
> @@ -16,16 +16,16 @@
> [...]
> +  version = "1.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "printfn";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-s6b15FhVfEwsHtVt4bhd6LDxl/WW1PXlUrH2XFOTT5E=";
> +    sha256 = "sha256-X96r5wN5eq1PZD/JGqnG/0kg6PYEdnj5h9zc+GXQjQM=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
