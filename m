From: "Naora" <jorisgundermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dream-html: fix adding ppxlib
Date: Tue, 17 Jun 2025 13:24:16 +0000
Message-ID: <417536.patch.f919026c2672@nixpkgs.nixlore.dev>
In-Reply-To: <417536@nixpkgs.nixlore.dev>
References: <417536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417536/commits/f919026c26729a69c1f2050455f51322ac71afe3
X-GitHub-Login: Naora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream-html/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
index 30eb1d295781..35138a6ceeaf 100644
--- a/pkgs/development/ocaml-modules/dream-html/default.nix
+++ b/pkgs/development/ocaml-modules/dream-html/default.nix
@@ -3,12 +3,17 @@
   buildDunePackage,
   dream,
   pure-html,
+  ppxlib,
 }:
 
 buildDunePackage {
   pname = "dream-html";
   inherit (pure-html) src version;
 
+  buildInputs = [
+    ppxlib
+  ];
+
   propagatedBuildInputs = [
     pure-html
     dream
