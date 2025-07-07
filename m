From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] seppo: add updateScript
Date: Mon, 07 Jul 2025 10:05:44 +0000
Message-ID: <423163.patch.4bf6ed6bf6ea@nixpkgs.nixlore.dev>
In-Reply-To: <423163@nixpkgs.nixlore.dev>
References: <423163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423163/commits/4bf6ed6bf6ea858dd66c7a70cff447c9ded37a99
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seppo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
index 3121d2274cc9..3b156796f881 100644
--- a/pkgs/by-name/se/seppo/package.nix
+++ b/pkgs/by-name/se/seppo/package.nix
@@ -4,6 +4,7 @@
   ocaml-crunch,
   seppo,
   lib,
+  nix-update-script,
 }:
 
 let
@@ -59,6 +60,10 @@ ocamlPackages.buildDunePackage {
     xmlm
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://seppo.mro.name";
     description = "Personal Social Web";
