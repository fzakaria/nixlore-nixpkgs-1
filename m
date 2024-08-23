From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Fri, 23 Aug 2024 12:49:32 +0000
Message-ID: <335969.rc1728918310@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1727997698@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1727997698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1728918310
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -34,6 +34,7 @@ in writeShellScriptBin "patch-nupkgs" (''
>        if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
>    }
>    cd "$1"
> +'' + lib.optionalString stdenv.isLinux ''

I think I'll leave this as-is for now.  `isElf` is something to consider for the future, but everything else is using `isLinux` and `isDarwin`.  I think realistically this can happen if/when we make dotnet work on BSD.
