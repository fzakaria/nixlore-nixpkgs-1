From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Fri, 16 Aug 2024 15:44:59 +0000
Message-ID: <322392.rc1720017414@nixpkgs.nixlore.dev>
In-Reply-To: <322392.patch.71299db32fa0@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.patch.71299db32fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1720017414
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -1,43 +1,65 @@
> [...]
> +      "-Dlibtracefs=disabled"
> +      # Use asciidoctor due to xmlto errors
> +      "-Dasciidoctor=enabled"
> +      "-Dsystemd=disabled"
> +      "-Diniparserdir=${iniparser}"
>      ];
>  
>    patchPhase = ''

When a phase is overriden, you need to add its `pre-` and `post-` hooks:

```suggestion
  patchPhase = ''
    runHook prePatch

    patchShebangs test

    substituteInPlace git-version --replace /bin/bash ${stdenv.shell}
    substituteInPlace git-version-gen --replace /bin/sh ${stdenv.shell}

    runHook postPatch
  '';
```
