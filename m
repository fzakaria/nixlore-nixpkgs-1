From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocamlPackages.posixat
Date: Mon, 06 Jan 2025 13:35:09 +0000
Message-ID: <369987.c2573124503@nixpkgs.nixlore.dev>
In-Reply-To: <369987@nixpkgs.nixlore.dev>
References: <369987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369987#issuecomment-2573124503
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce.  Can you please slightly elaborate? The following works for me on nixos 24.11:

~~~
$ nix-shell -p ocaml ocamlPackages.findlib ocamlPackages.posixat --pure
$ ocaml -I $(ocamlfind query findlib)/..
OCaml version 5.2.1
Enter #help;; for help.

# #use "topfind";;
- : unit = ()
Findlib has been successfully loaded. Additional directives:
[…]
# #require "posixat";;
[…]
# Posixat.has_mkfifoat;;
- : Base.bool = true
#
~~~
