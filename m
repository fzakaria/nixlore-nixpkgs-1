From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Sun, 25 Aug 2024 13:34:54 +0000
Message-ID: <336801.rc1730350990@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1730350990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  # Modules/objc/libffi_extra.m:94:15: error:
> +  # incompatible integer to pointer conversion assigning to 'ffi_closure *' from 'int' [-Wint-conversion]
> +  # Using libffi from MacOS SDK solves this issue
> +
> +  # TODO: This is the most straightforward way to fis the build yet it is not entirely obvious if
> +  # apple_libffi deserves its own package or can be safely replaced with libffi with some patches or workarounds
> +  apple_libffi = stdenv.mkDerivation {
> +    name = "apple-libffi";

Use pname and inherit the version please
