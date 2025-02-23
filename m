From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codec2: fix cross compilation
Date: Sun, 23 Feb 2025 12:42:30 +0000
Message-ID: <384418.rc1966769083@nixpkgs.nixlore.dev>
In-Reply-To: <384418.patch.b290d10aef3f@nixpkgs.nixlore.dev>
References: <384418@nixpkgs.nixlore.dev> <384418.patch.b290d10aef3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384418#discussion_r1966769083
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
> @@ -18,12 +19,23 @@ stdenv.mkDerivation rec {
>      hash = "sha256-69Mp4o3MgV98Fqfai4txv5jQw2WpoPuoWcwHsNAFPQM=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    buildPackages.stdenv.cc

There should be a comment here why this is needed.
