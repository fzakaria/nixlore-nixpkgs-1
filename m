From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:25:09 +0000
Message-ID: <261947.rc1387538090@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.92b2cbc6a438@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.92b2cbc6a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387538090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -27,6 +31,8 @@ in lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
>    export lib=$out;
>  '' + lib.optionalString langAda ''
>    export PATH=${gnat-bootstrap}/bin:$PATH
> +'' + lib.optionalString (langD && lib.versionAtLeast version "12") ''
> +  export PATH=${gdc}/bin:$PATH

```suggestion
'' + lib.optionalString (langD && lib.versionAtLeast version "12") ''
  export PATH=${gdc}/bin:$PATH
```

Can't this be accomplished by putting `gdc` in `nativeBuildInputs` instead?

(I suppose `langAda` ought to be doing this too)
