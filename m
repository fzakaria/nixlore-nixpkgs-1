From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1
Date: Wed, 05 Feb 2025 09:00:45 +0000
Message-ID: <378691.rc1942479838@nixpkgs.nixlore.dev>
In-Reply-To: <378691.rc1942372540@nixpkgs.nixlore.dev>
References: <378691@nixpkgs.nixlore.dev> <378691.rc1942372540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378691#discussion_r1942479838
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -9,33 +9,46 @@
> [...]
> +    c-blosc2
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
> +
> +  maturinBuildFlags = [
> +    "--no-default-features"
> +    "--features"
> +    # default features from Cargo.toml, modified to specify -shared
> +    "extension-module,snappy,lz4,bzip2,brotli,xz,zstd,gzip,zlib,deflate,blosc2-shared,use-system-isal-shared,igzip-shared,ideflate-shared,izlib-shared,use-system-blosc2-shared"

Oh, you are right that they are disabled by default now. I suppose we can do that for this version already.

About xz and the others, I'm not 100% sure. Maybe they are always shared. I'll check.
