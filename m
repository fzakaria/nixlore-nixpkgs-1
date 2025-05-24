From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.prettier: Add version test
Date: Sat, 24 May 2025 13:05:23 +0000
Message-ID: <410507.patch.66654e9fc97c@nixpkgs.nixlore.dev>
In-Reply-To: <410507@nixpkgs.nixlore.dev>
References: <410507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410507/commits/66654e9fc97ce272979d7f5796df53b6497f2d69
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should avoid issues like
<https://github.com/NixOS/nixpkgs/pull/362151#issuecomment-2896354830>.
---
 pkgs/development/node-packages/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 6609200b9aef..70cc6a000113 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -231,6 +231,12 @@ final: prev: {
     };
   };
 
+  prettier = prev.prettier.override {
+    passthru.tests.version = pkgs.testers.testVersion {
+      package = final.prettier;
+    };
+  };
+
   wavedrom-cli = prev.wavedrom-cli.override {
     nativeBuildInputs = [
       pkgs.pkg-config
