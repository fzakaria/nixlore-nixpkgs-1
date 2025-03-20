From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:40:33 +0000
Message-ID: <391520.rc2006050044@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006050044
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -34,6 +35,16 @@ stdenv.mkDerivation ({
> [...]
>    '';
>  
> +  doCheck = !isBroken;
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # HOME is needed because tree-sitter needs a writable home folder
> +    HOME=. ${lib.getExe tree-sitter} test

Should we use 
```nix
nativeCheckInputs = [
      writableTmpDirAsHomeHook
];
```
