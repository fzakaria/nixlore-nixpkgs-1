From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Wed, 17 Jul 2024 11:45:05 +0000
Message-ID: <314998.rc1680909190@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1680572957@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1680572957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1680909190
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -208,6 +227,11 @@ stdenv.mkDerivation (finalAttrs: {
>      for f in $out/bin/qemu-system-*; do
>        wrapGApp $f
>      done
> +  '' + lib.optionalString stdenv.hostPlatform.isStatic ''
> +    # HACK: Otherwise the result will have the entire buildinput closure

Thank you, [applied](https://github.com/NixOS/nixpkgs/compare/775b948c91c88eee09e707a925929aa8bf66fdeb..029f986c6b9f64edb55778bd1e083860696ac2a2).
