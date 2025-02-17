From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Mon, 17 Feb 2025 13:14:33 +0000
Message-ID: <378737.rc1958219227@nixpkgs.nixlore.dev>
In-Reply-To: <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1958219227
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

```suggestion
        lib.makeLibraryPath [
          swtpm
          tpm2-tools
        ] ++ lib.optionals (!abrmdSupport) [
          # Only add this if userspace‐resource manager support has been disabled to check
          # during testing whether it has been properly linked at compile time during.
          tpm2-abrmd
        ]
```
