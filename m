From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sat, 22 Feb 2025 16:49:52 +0000
Message-ID: <378737.rc1966554820@nixpkgs.nixlore.dev>
In-Reply-To: <378737.rc1958219227@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.rc1958219227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1966554820
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -1,109 +1,195 @@
> [...]
> -        $out/lib/libtpm2_pkcs11.so.0.0.0
> +      # Enable tests to load TCTI modules
> +      export LD_LIBRARY_PATH+=":${
> +        lib.makeLibraryPath [
> +          swtpm
> +          tpm2-abrmd
> +          tpm2-tools
> +        ]

Maybe my approach to inject the linker flags was incorrect. If in doubt, just revert to the previous variant using `patchelf`.
