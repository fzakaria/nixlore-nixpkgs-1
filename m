From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mupdf: 1.23.0 -> 1.23.5; only build and install shared libraries
Date: Thu, 02 Nov 2023 11:18:16 +0000
Message-ID: <261113.rc1379949236@nixpkgs.nixlore.dev>
In-Reply-To: <261113.rc1379942890@nixpkgs.nixlore.dev>
References: <261113@nixpkgs.nixlore.dev> <261113.rc1379942890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261113#discussion_r1379949236
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libclang/default.nix b/pkgs/development/python-modules/libclang/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  inherit (libclang) version src;
> +
> +  buildInputs = [ setuptools ];
> +
> +  postUnpack = ''
> +    # set source root to python bindings
> +    sourceRoot="$sourceRoot/clang/bindings/python"

Sorry, I was still using LLVM 11 apparently, so this is unnecessary.
