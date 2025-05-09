From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install dllcamlzip.so into the stublibs directory
Date: Fri, 09 May 2025 05:03:11 +0000
Message-ID: <405401.c2865113319@nixpkgs.nixlore.dev>
In-Reply-To: <405401@nixpkgs.nixlore.dev>
References: <405401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405401#issuecomment-2865113319
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you use `ln` rather than, say, `mv`?

An other possible patch is to create the `stublibs` directory prior to installation, as for instance as follows:

~~~
--- a/pkgs/development/ocaml-modules/camlzip/default.nix
+++ b/pkgs/development/ocaml-modules/camlzip/default.nix
@@ -63,7 +63,9 @@ stdenv.mkDerivation {

   inherit (param) patches;

-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
+  '';

   postPatch =
     param.postPatchInit
~~~
