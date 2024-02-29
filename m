From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: Remove `--local-interfaces` workaround
Date: Thu, 29 Feb 2024 16:38:16 +0000
Message-ID: <292126.rc1507874328@nixpkgs.nixlore.dev>
In-Reply-To: <292126.rc1506387886@nixpkgs.nixlore.dev>
References: <292126@nixpkgs.nixlore.dev> <292126.rc1506387886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292126#discussion_r1507874328
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/lib.nix b/pkgs/build-support/agda/lib.nix
> @@ -6,7 +6,7 @@
>    * interfaceFile "Everything.agda" == "Everything.agdai"
>    * interfaceFile "src/Everything.lagda.tex" == "src/Everything.agdai"
>    */
> -  interfaceFile = agdaFile: lib.head (builtins.match ''(.*\.)l?agda(\.(md|org|rst|tex|typ))?'' agdaFile) + "agdai";
> +  interfaceFile = agdaVersion: agdaFile: "./_build/" + agdaVersion + "/agda/" + lib.head (builtins.match ''./(.*\.)l?agda(\.(md|org|rst|tex|typ))?'' agdaFile) + "agdai";

Excerpt from `git log`:

> commit 226299e1a2e8dbc9ee8b10042182d8a1f47d7f16
> Author: Alexander Ben Nasrallah <me@abn.sh>
> Date:   Mon Jan 18 20:01:31 2021 +0100
>
>     agdaPackages.mkDerivation: don't install Everything module
>
>     The Everthing module is not part of a library and should therefore
>     not be copied to the nix store.
>
>     This is particularly bad, if the Everything module is defined in
>     an agda library included directory, e.g. consider an agda-lib with
>
>         include: .
>
>     and Everything.agda in the project root (.), in which case the
>     Everything module would become part of the library.
>     If multiple such projects are in the dependency tree, the Everything
>     module becomes ambiguous and the build would fail.

However, in the case of 1lab and agdarsec the everything file kind of act as documentation so I'm not sure what should be done there.
