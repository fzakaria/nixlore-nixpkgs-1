From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dell-command-configure: fix self inclusive src
Date: Sun, 28 Apr 2024 15:46:28 +0000
Message-ID: <307479.rc1582205854@nixpkgs.nixlore.dev>
In-Reply-To: <307479.rc1582198321@nixpkgs.nixlore.dev>
References: <307479@nixpkgs.nixlore.dev> <307479.rc1582198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307479#discussion_r1582205854
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dell-command-configure/default.nix b/pkgs/tools/system/dell-command-configure/default.nix
> @@ -55,7 +55,12 @@ let
> [...]
>  
> -    src = ./.;
> +    src = lib.fileset.toSource {
> +      root = ./.;
> +      fileset = lib.fileset.unions [
> +        ./wrapper-lib.c
> +      ];
> +    };

you mean something like?:
```
unpackPhase = ''
  cp ${./wrapper-lib.c} wrapper-lib.c
'';
```
