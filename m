From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: 0.3 -> 0.3-unstable-2024-03-16
Date: Sat, 16 Mar 2024 21:42:14 +0000
Message-ID: <296470.rc1527283926@nixpkgs.nixlore.dev>
In-Reply-To: <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
References: <296470@nixpkgs.nixlore.dev> <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296470#discussion_r1527283926
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -2,24 +2,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "medusalix";
>      repo = pname;
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-h+j4xCV9R6hp9trsv1NByh9m0UBafOz42ZuYUjclILE=";
> +    rev = "948d2302acdd6333295eaba4da06d96677290ad3";
> +    sha256 = "sha256-srAEw1ai5KT0rmVUL3Dut9R2mNb00AAZVCcINikh2sM=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
