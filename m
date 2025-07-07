From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bytesrw: init at 0.1.0; ocamlPackages.jsont: init at 0.1.1
Date: Mon, 07 Jul 2025 14:27:47 +0000
Message-ID: <422974.rc2190271093@nixpkgs.nixlore.dev>
In-Reply-To: <422974.rc2189250726@nixpkgs.nixlore.dev>
References: <422974@nixpkgs.nixlore.dev> <422974.rc2189250726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422974#discussion_r2190271093
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-bLbTfRVz/Jzuy2LnQeTEHQGojfA34M+Xj7LODpBAVK4=";
> +  };
> +
> +  buildInputs = [
> +    # docs say these are option, but buildTopkgPackage doesn’t handle missing
> +    # dependencies
> +    brr
> +    bytesrw

Do they go in both places, because if not, it fails to build:

```sh-session
$ git diff
diff --git i/pkgs/development/ocaml-modules/jsont/default.nix w/pkgs/development/ocaml-modules/jsont/default.nix
index 2215079dfdb8..2a18876293c4 100644
--- i/pkgs/development/ocaml-modules/jsont/default.nix
+++ w/pkgs/development/ocaml-modules/jsont/default.nix
@@ -18,7 +18,7 @@ buildTopkgPackage rec {
     hash = "sha256-bLbTfRVz/Jzuy2LnQeTEHQGojfA34M+Xj7LODpBAVK4=";
   };
 
-  buildInputs = [
+  propogatedBuildInputs = [
     # docs say these are option, but buildTopkgPackage doesn’t handle missing
     # dependencies
     brr
$ nix-build -A ocamlPackages.jsont
this derivation will be built:
  /nix/store/ymbf35if9ajscyiw2amslsn14rynnhh4-ocaml5.3.0-jsont-0.1.1.drv
building '/nix/store/ymbf35if9ajscyiw2amslsn14rynnhh4-ocaml5.3.0-jsont-0.1.1.drv' on 'ssh://olisbokollix-builder'...
copying path '/nix/store/h8pn3rfbbi9l0l5fxvsc8i0wipr4mdw1-ocaml5.3.0-gen-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/67rsxaa2sy6wc7wcla4zdd488lqplwaj-ocaml5.3.0-sedlex-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7wbr42ljx5mq3ih9h919r20v9sil5lfy-ocaml5.3.0-js_of_ocaml-compiler-6.0.1' from 'https://cache.nixos.org'...
copying 4 paths...
copying path '/nix/store/3fw8iy1js6kmh96bhlrjr1rd31d4v541-source' to 'ssh://olisbokollix-builder'...
copying path '/nix/store/jbwfnzk6fbfkcl6nl2wjg3dqfjhq2as6-ocaml5.3.0-bytesrw-0.1.0' to 'ssh://olisbokollix-builder'...
copying path '/nix/store/kvya75cw1ckpigxzkrwqys0kjg0q1hz4-ocaml5.3.0-js_of_ocaml-toplevel-6.0.1' to 'ssh://olisbokollix-builder'...
copying path '/nix/store/wmrfrddy8a7nwax695h6f13c7i5kl9zq-ocaml5.3.0-brr-0.0.7' to 'ssh://olisbokollix-builder'...
Running phase: unpackPhase
unpacking source archive /nix/store/3fw8iy1js6kmh96bhlrjr1rd31d4v541-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
+ ocamlfind ocamlc -config
+ ocamlfind ocamldep -modules src/jsont_base.ml > src/jsont_base.ml.depends
+ ocamlfind ocamldep -modules src/jsont_base.mli > src/jsont_base.mli.depends
+ ocamlfind ocamlc -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont_base.cmi src/jsont_base.mli
+ ocamlfind ocamldep -modules src/jsont.ml > src/jsont.ml.depends
+ ocamlfind ocamldep -modules src/jsont.mli > src/jsont.mli.depends
+ ocamlfind ocamlc -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont.cmi src/jsont.mli
+ ocamlfind ocamlopt -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont_base.cmx src/jsont_base.ml
+ ocamlfind ocamlopt -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont.cmx src/jsont.ml
+ ocamlfind ocamlopt -a -I src src/jsont_base.cmx src/jsont.cmx -o src/jsont.cmxa
+ ocamlfind ocamlopt -shared -linkall -I src src/jsont.cmxa -o src/jsont.cmxs
+ ocamlfind ocamlc -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont_base.cmo src/jsont_base.ml
+ ocamlfind ocamlc -c -g -bin-annot -safe-string -I src -I src/bytesrw -o src/jsont.cmo src/jsont.ml
+ ocamlfind ocamlc -a -I src src/jsont_base.cmo src/jsont.cmo -o src/jsont.cma
+ ocamlfind ocamldep -package bytesrw -modules src/bytesrw/jsont_bytesrw.ml > src/bytesrw/jsont_bytesrw.ml.depends
+ ocamlfind ocamldep -package bytesrw -modules src/bytesrw/jsont_bytesrw.ml > src/bytesrw/jsont_bytesrw.ml.depends
ocamlfind: Package `bytesrw' not found
Command exited with code 2.
pkg.ml: [ERROR] cmd ['ocamlbuild' '-use-ocamlfind' '-classic-display' '-j' '4' '-tag' 'debug'
     '-build-dir' '_build' 'opam' 'pkg/META' 'CHANGES.md' 'LICENSE.md'
     'README.md' 'src/jsont.a' 'src/jsont.cmxs' 'src/jsont.cmxa'
     'src/jsont.cma' 'src/jsont.cmx' 'src/jsont.cmi' 'src/jsont.mli'
     'src/jsont_base.cmx' 'src/bytesrw/jsont_bytesrw.a'
     'src/bytesrw/jsont_bytesrw.cmxs' 'src/bytesrw/jsont_bytesrw.cmxa'
     'src/bytesrw/jsont_bytesrw.cma' 'src/bytesrw/jsont_bytesrw.cmx'
     'src/bytesrw/jsont_bytesrw.cmi' 'src/bytesrw/jsont_bytesrw.mli'
     'src/brr/jsont_brr.a' 'src/brr/jsont_brr.cmxs' 'src/brr/jsont_brr.cmxa'
     'src/brr/jsont_brr.cma' 'src/brr/jsont_brr.cmx' 'src/brr/jsont_brr.cmi'
     'src/brr/jsont_brr.mli' 'doc/index.mld' 'doc/cookbook.mld'
     'test/jsont_tool.native']: exited with 10
```
