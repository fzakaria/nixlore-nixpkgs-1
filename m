From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 31 Dec 2024 13:53:36 +0000
Message-ID: <367757.rc1900124131@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1900124131
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -155,7 +155,7 @@ in
>        };
>  
>        background = mkOption {
> -        type = types.either types.path (types.strMatching "^#[0-9]\{6\}$");
> +        type = types.either types.path (types.strMatching "^#[0-9]\\{6\\}$");

```
nix-repl> "^#[0-9]\{6\}$"
"^#[0-9]{6}$"

nix-repl> "^#[0-9]\\{6\\}$"
"^#[0-9]\\{6\\}$"
```

The latter is not a valid regex

```
nix-repl> builtins.match "^#[0-9]\\{6\\}$" "#123456"
error:
       … while calling the 'match' builtin
         at «string»:1:1:
            1| builtins.match "^#[0-9]\\{6\\}$" "#123456"
             | ^

       error: invalid regular expression '^#[0-9]\{6\}$'
```

If it is supposed to match a hex color then i think the regex ought to be `"^#[0-9a-fA-F]{6}$"`
