From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maim: use C++17 for icu >= 76 compat
Date: Mon, 24 Feb 2025 20:34:25 +0000
Message-ID: <384853.rc1968381873@nixpkgs.nixlore.dev>
In-Reply-To: <384853.patch.9d1375901cab@nixpkgs.nixlore.dev>
References: <384853@nixpkgs.nixlore.dev> <384853.patch.9d1375901cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384853#discussion_r1968381873
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
> @@ -52,6 +53,15 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  patches = [
> +    # Use C++17 as required by icu
> +    (fetchpatch {
> +      name = "maim-c++-17.patch";
> +      url = "https://github.com/naelstrof/maim/commit/e7fe09b6734baeb59081b8805be542c92178cf0f.patch";
> +      sha256 = "0z9zvrr8msfli88jmhxm5knysi385s48j2w7zpacc7qhf4c5zh8c";

Should probably use `hash = ""`; with an SRI hash instead of using `sha256 = ` directly
