From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 02 Feb 2024 18:04:07 +0000
Message-ID: <271496.rc1476491375@nixpkgs.nixlore.dev>
In-Reply-To: <271496.rc1474936139@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.rc1474936139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1476491375
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      rustc.llvmPackages.clangNoLibc
> +      rustc.llvmPackages.lld
> +      wasm-bindgen-cli
> +    ];
> +
> +    buildPhase = ''

I think I originally omitted it because `buildRustPackage` seems to run additional logic and this did not work when the code was compiled just for wasm. I changed it to `mkDerivation`.
