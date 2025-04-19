From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Sat, 19 Apr 2025 14:35:38 +0000
Message-ID: <399040.rc2051495034@nixpkgs.nixlore.dev>
In-Reply-To: <399040.rc2051268063@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.rc2051268063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051495034
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
> @@ -30,9 +24,9 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> -  nativeBuildInputs = [ swig ] ++ lib.optionals (!withApplePCSC) [ pkg-config ];
> +  nativeBuildInputs = [ swig ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
>  
> -  buildInputs = if withApplePCSC then [ PCSC ] else [ pcsclite ];
> +  buildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) pcsclite;

`lib.optional cond [ pkg ]` produces `[ [ pkg ] ]`, which doesn’t behave like you might expect. Since `lib.optionals` also scales better when you add more, I (and others) personally prefer using `lib.optionals` in all cases.
