From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: expected a set but found a list
Date: Fri, 03 Jan 2025 00:23:30 +0000
Message-ID: <370426.c2568552146@nixpkgs.nixlore.dev>
In-Reply-To: <370426@nixpkgs.nixlore.dev>
References: <370426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370426#issuecomment-2568552146
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you might want to place your code surounded by  ```, otherwise it is not really good readable.

according the eval error, i kind of suspect `programs.nix-ld.libraries` causing partly the issue, to be specific `pkgs.steam-run.fhsenv.args.multiPkgs`, as evaling that on my config without any passed arguments raises the same error 

```
nix-repl> pkgs.steam-run.fhsenv.args.multiPkgs pkgs  
error:
       … while evaluating the attribute 'steam-run.fhsenv.args.multiPkgs'
         at /nix/store/c6nv2fj1iyqi6cn670k6h9mi1ml1p746-source/pkgs/stdenv/generic/make-derivation.nix:403:7:
          402|       builder = attrs.realBuilder or stdenv.shell;
          403|       args = attrs.args or ["-e" ./source-stdenv.sh (attrs.builder or ./default-builder.sh)];
             |       ^
          404|       inherit stdenv;

       … while selecting an attribute
         at «string»:1:1:
            1| pkgs.steam-run.fhsenv.args.multiPkgs pkgs
             | ^

       error: expected a set but found a list: [ "-e" /nix/store/c6nv2fj1iyqi6cn670k6h9mi1ml1p746-source/pkgs/stdenv/generic/source-stdenv.sh «thunk» ]
```

Is that by chance new? otherwise it fhs builder might have changed here, if i recall correctly there was quite some work done on it between 24.05 and 24.11
