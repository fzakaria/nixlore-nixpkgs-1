From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.hardcaml_waveterm: init at 0.17
Date: Mon, 26 Aug 2024 18:51:10 +0000
Message-ID: <337528.patch.dfeac5e402ee@nixpkgs.nixlore.dev>
In-Reply-To: <337528@nixpkgs.nixlore.dev>
References: <337528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337528/commits/dfeac5e402ee9c1ffaa00f56c16e6a1dc3e25c2a
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.17.nix         | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index b388dab4496c..4750622b8e2a 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -707,6 +707,27 @@ with self;
     doCheck = false; # hardcaml_waveterm as recursve checkInput dependency
   };
 
+  hardcaml_waveterm = janePackage {
+    pname = "hardcaml_waveterm";
+    hash = "sha256-R7NTEJel52KjdzRrTtJaX0dx1kuzxVqNHGwi4ORaR9k=";
+    meta.description = "Hardcaml is an OCaml library for designing hardware";
+    propagatedBuildInputs = [
+      async
+      base
+      bignum
+      core
+      core_unix
+      cryptokit
+      hardcaml
+      notty
+      notty_async
+      ppx_jane
+      re
+      stdio
+      num
+    ];
+  };
+
   hex_encode = janePackage {
     pname = "hex_encode";
     hash = "sha256-5DqaCJllphdEreOpzAjT61qb3M6aN9b2xhiUjHVLrvE=";
