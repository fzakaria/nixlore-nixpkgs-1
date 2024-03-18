From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: Remove `--local-interfaces` workaround
Date: Mon, 18 Mar 2024 14:19:04 +0000
Message-ID: <292126.rc1528656282@nixpkgs.nixlore.dev>
In-Reply-To: <292126.rc1506387886@nixpkgs.nixlore.dev>
References: <292126@nixpkgs.nixlore.dev> <292126.rc1506387886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292126#discussion_r1528656282
X-GitHub-Login: ncfavier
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

Well, except now `cubical` fails to build because the default `Everything.agda` isn't there. We should not fail if `rm` fails; perhaps add `-f`?
