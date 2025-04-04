From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-pdf: misc improvements in package, module, vmtest
Date: Fri, 04 Apr 2025 00:20:37 +0000
Message-ID: <387364.rc2027911765@nixpkgs.nixlore.dev>
In-Reply-To: <387364.patch.ce5e427987eb@nixpkgs.nixlore.dev>
References: <387364@nixpkgs.nixlore.dev> <387364.patch.ce5e427987eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387364#discussion_r2027911765
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>    buildInputs = [ cups ];
>  
>    postPatch = ''
> -    sed -r 's|(gscall, size, ")cp |\1${coreutils}/bin/cp |' cups-pdf.c -i
> +    sed -r 's|(gscall, size, ")cp |\1${lib.getExe' coreutils "cp"} |' cups-pdf.c -i

Would it be practical to use `substituteInPlace` and `--replace-fail` instead of `sed` here? Generally, this is preferred over using `sed`.

Something like:

```suggestion
    substituteInPlace cups-pdf.c \
      --replace-fail \
        'gscall, size, "cp ' \
        'gscall, size, "${lib.getExe' coreutils "cp"} '
```

or maybe even:

```suggestion
    substituteInPlace cups-pdf.c \
      --replace-fail \
        '"cp ' \
        '"${lib.getExe' coreutils "cp"} '
```
