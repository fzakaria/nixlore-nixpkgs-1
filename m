From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 09:18:29 +0000
Message-ID: <403993.rc2072565372@nixpkgs.nixlore.dev>
In-Reply-To: <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev> <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#discussion_r2072565372
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -6,19 +6,49 @@
> [...]
> +    pname = "zoom";
> +    version = versions.${system} or throwSystem;
> +
> +    src = srcs.${system} or throwSystem;
> +
> +    dontUnpack = lib.optionals stdenv.hostPlatform.isLinux true;
> +    unpackPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.getExe xar} -xf $src

I think it's cleaner to put those programs into `nativeBuildInputs` (with the exception of `gzip` -- see above) and then just use them from the resulting `$PATH`, i.e., without absolute paths.  It might be a theoretical concern in this case, but I suspect that -- in general -- it helps cross-"compiling", and it appears to be a common pattern in nixpkgs.

When this is done, the comment about missing libraries below probably needs adaption.
