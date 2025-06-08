From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 15:44:38 +0000
Message-ID: <403839.rc2134745782@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134654126@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134654126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134745782
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -82,6 +86,24 @@ checkConfigOutput() {
> [...]
>  }
> 
> +checkJsonOutput() {
> +  local path=$1
> +  local actual expected diff
> +  actual="$(local-nix-instantiate -A actual "$path")"
> +  expected="$(local-nix-instantiate -A expected "$path")"
> +  diff=$(jd <(echo "$actual") <(echo "$expected") || true)

Nix is reasonably useful for diffing JSON since a couple releases back.
```console
$ echo '[{ "a": { "b": true } }]' > a.json

$ echo '[{ "a": { "c": true } }]' > b.json

$ nix-instantiate --expr --eval 'let inherit (import ./lib) importJSON; in assert importJSON ./a.json == importJSON ./b.json; true'
error:
       … while evaluating the condition of the assertion '((importJSON /home/user/src/nixpkgs-master/a.json) == (importJSON /home/user/src/nixpkgs-master/b.json))'
         at «string»:1:43:
            1| let inherit (import ./lib) importJSON; in assert importJSON ./a.json == importJSON ./b.json; true
             |                                           ^

       … while comparing list element 0

       … while comparing attribute 'a'

       error: attribute name 'b' is contained in '{ b = true; }', but not in '{ c = true; }'

```

`jd`, a purpose-built tool, is probably nicer, but all in all, I think Nix is the best tool for this use case.
