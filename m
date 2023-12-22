From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fstar: build with dune
Date: Fri, 22 Dec 2023 12:41:56 +0000
Message-ID: <275924.c1867643424@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924#issuecomment-1867643424
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pnmadelaine Thanks for fixing this!

I've just tried this PR and F* builds correctly for me and seems to work fine.

However, I am running into one issue. I have a tiny F* program which gets extracted to OCaml and builds fine when using PR #275889 but fails to build with this PR unless I apply the following patch to my program's `default.nix`:

```diff
diff --git a/default.nix b/default.nix
index 7a8e9c7..49b7c49 100644
--- a/default.nix
+++ b/default.nix
@@ -25,6 +25,18 @@ stdenv.mkDerivation {

   nativeBuildInputs = with ocamlPackages; [ findlib fstar ocaml ocamlbuild tup z3_4_8_5 ];

+  buildInputs = with ocamlPackages; [
+    batteries
+    menhirLib
+    pprint
+    process
+    ppx_deriving
+    ppx_deriving_yojson
+    sedlex
+    stdint
+    zarith
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
```

The issue is that `fstar.lib` requires those libraries (but my program doesn't, or at least, not directly).

This is normally fixed by moving these libraries in the `fstarDune` derivation from `buildInputs` to `propagatedBuildInputs` so that downstream derivations don't have to declare these dependencies manually.

However, since in this case the `fstarDune` derivation is not the actual derivation that gets exported to `all-packages.nix`, it might be slightly more awkward. I think it would require not only moving those libraries to `propagatedBuildInputs` in `fstarDune`, but it would also require adding `fstarDune` to the `buildInputs` of the main `fstar` derivation as well, I think...
