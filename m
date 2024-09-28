From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] srcOnly: some readability improvements
Date: Sat, 28 Sep 2024 19:44:01 +0000
Message-ID: <344699.rc1779743854@nixpkgs.nixlore.dev>
In-Reply-To: <344699.patch.b49e3778afd7@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev> <344699.patch.b49e3778afd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699#discussion_r1779743854
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -1,22 +1,37 @@
> [...]
> -  dontUnpack = false;
> -  dontInstall = false;
> -  phases = ["unpackPhase" "patchPhase" "installPhase"];
> -})
> +if (args.dontUnpack or false) then
> +  lib.warn "srcOnly: derivation has dontUnpack set, overriding"
> +else
> +  drv

`lib.warn` doesn't have enough parameters!

```suggestion
lib.warnIf (args.dontUnpack or false) "srcOnly: derivation has dontUnpack set, overriding" drv
```
