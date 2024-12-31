From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 31 Dec 2024 13:44:06 +0000
Message-ID: <367757.rc1900120432@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1900120432
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -36,7 +36,7 @@ let
>    };
>  
>    intOrNumberOrRange = lib.types.either lib.types.ints.unsigned (
> -    lib.types.strMatching "[[:digit:]]+(\-[[:digit:]]+)?"
> +    lib.types.strMatching "[[:digit:]]+(\\-[[:digit:]]+)?"

```
nix-repl> "[[:digit:]]+(\-[[:digit:]]+)?"
"[[:digit:]]+(-[[:digit:]]+)?"

nix-repl> "[[:digit:]]+(\\-[[:digit:]]+)?"
"[[:digit:]]+(\\-[[:digit:]]+)?"

nix-repl> builtins.match "[[:digit:]]+(\\-[[:digit:]]+)?"  ""                        
error:
       … while calling the 'match' builtin
         at «string»:1:1:
            1| builtins.match "[[:digit:]]+(\\-[[:digit:]]+)?"  ""
             | ^

       error: invalid regular expression '[[:digit:]]+(\-[[:digit:]]+)?'
```
