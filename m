From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 31 Dec 2024 13:42:37 +0000
Message-ID: <367757.rc1900119918@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1900119918
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -93,7 +93,7 @@ let
>    # The idea is to match everything that looks like `$term =`
>    # but not `# $term something something`
>    # or `# $term = some value` because those are comments.
> -  configContainsSetting = lines: term: (match "^[^#]*\b${term}\b.*=" lines) != null;
> +  configContainsSetting = lines: term: (match "^[^#]*\\b${term}\\b.*=" lines) != null;

```
nix-repl> "^[^#]*\b${term}\b.*="
"^[^#]*bfoobarb.*="

nix-repl> "^[^#]*\\b${term}\\b.*="
"^[^#]*\\bfoobar\\b.*="

nix-repl> builtins.match "^[^#]*\\b${term}\\b.*="  ""
error:
       … while calling the 'match' builtin
         at «string»:1:1:
            1| builtins.match "^[^#]*\\b${term}\\b.*="  ""
             | ^

       error: invalid regular expression '^[^#]*\bfoobar\b.*='
```
