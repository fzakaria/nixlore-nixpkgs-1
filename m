From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: Rework build script with RPM spec
Date: Thu, 27 Feb 2025 17:43:11 +0000
Message-ID: <381315.rc1974067267@nixpkgs.nixlore.dev>
In-Reply-To: <381315.patch.6a289bafb98f@nixpkgs.nixlore.dev>
References: <381315@nixpkgs.nixlore.dev> <381315.patch.6a289bafb98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381315#discussion_r1974067267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
> @@ -71,28 +110,33 @@ stdenv.mkDerivation rec {
> [...]
> +      cnrdrvcups-lb-${version}/{cngplp/files,pdftocpca}/Makefile.am \
> +      --replace-fail /usr "$out"
> +
> +    substituteInPlace cnrdrvcups-common-${version}/cngplp/Makefile.am \
> +      --replace-fail etc/cngplp "$out/etc/cngplp"
> +
> +    patchShebangs cnrdrvcups-common-${version}
> +    patchShebangs cnrdrvcups-lb-${version}

```suggestion
    patchShebangs cnrdrvcups-common-${version} cnrdrvcups-lb-${version}
```
