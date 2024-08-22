From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: adds support for libtpms backend
Date: Thu, 22 Aug 2024 12:21:47 +0000
Message-ID: <331676.rc1726952630@nixpkgs.nixlore.dev>
In-Reply-To: <331676.patch.17dd29c92615@nixpkgs.nixlore.dev>
References: <331676@nixpkgs.nixlore.dev> <331676.patch.17dd29c92615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331676#discussion_r1726952630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -63,6 +63,11 @@ stdenv.mkDerivation rec {
>        --replace '@PREFIX@' $out/lib/
>      substituteInPlace ./bootstrap \
>        --replace 'git describe --tags --always --dirty' 'echo "${version}"'
> +    for src in src/tss2-tcti/tcti-libtpms.c test/unit/tcti-libtpms.c; do
> +      substituteInPlace "$src" \
> +        --replace '"libtpms.so"' '"${libtpms.out}/lib/libtpms.so"' \
> +        --replace '"libtpms.so.0"' '"${libtpms.out}/lib/libtpms.so.0"'

```suggestion
        --replace-fail '"libtpms.so"' '"${libtpms.out}/lib/libtpms.so"' \
        --replace-fail '"libtpms.so.0"' '"${libtpms.out}/lib/libtpms.so.0"'
```
we should also replace the others to make sure that things match
