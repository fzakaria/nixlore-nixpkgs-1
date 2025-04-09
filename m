From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Wed, 09 Apr 2025 12:28:59 +0000
Message-ID: <393509.rc2035264085@nixpkgs.nixlore.dev>
In-Reply-To: <393509.rc2035214594@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.rc2035214594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2035264085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,287 @@
> [...]
> +      (lib.mesonBool "libstore:embedded-sandbox-shell" (
> +        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
> +      ))
> +      (lib.mesonBool "doc-gen" enableDocumentation)
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      (lib.mesonOption "libstore:sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
> +      # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50

There is nothing to be done except for dropping the comment as far as I can tell.
