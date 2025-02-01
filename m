From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Sat, 01 Feb 2025 17:58:52 +0000
Message-ID: <378580.rc1938316751@nixpkgs.nixlore.dev>
In-Reply-To: <378580.patch.a6dbc4b689a0@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev> <378580.patch.a6dbc4b689a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#discussion_r1938316751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -237,7 +237,6 @@ rec {
>    vmRunCommand = qemuCommand: writeText "vm-run" ''
>      ${coreutils}/bin/mkdir xchg
>      export > xchg/saved-env
> -    PATH=${coreutils}/bin
>  
>      if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
>        cp $NIX_ATTRS_JSON_FILE $NIX_ATTRS_SH_FILE xchg

What about this? is the PATH reset only after source $stdenv/setup?
