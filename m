From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.raylib: clean & fix
Date: Fri, 02 May 2025 07:30:16 +0000
Message-ID: <401338.c2846556108@nixpkgs.nixlore.dev>
In-Reply-To: <401338@nixpkgs.nixlore.dev>
References: <401338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401338#issuecomment-2846556108
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve taken the example from the [README](https://github.com/tjammer/raylib-ocaml#example).

Put the code in a file (say `rl.ml`) and run:

~~~
NIX_PATH=… nix-shell -p ocaml-ng.ocamlPackages.findlib ocaml-ng.ocamlPackages.raylib ocaml-ng.ocamlPackages.ocaml --run 'ocamlfind opt -package raylib -linkpkg -o rl.exe rl.ml && ./rl.exe'
~~~
