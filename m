From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] asciinema_3: add version test
Date: Tue, 17 Sep 2024 00:47:34 +0000
Message-ID: <342425.patch.5423565de854@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/5423565de854b5379500f64e5ed63ca9cfa1d9f2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema_3/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
index e0cbddb0fea7..a7112ffa37df 100644
--- a/pkgs/by-name/as/asciinema_3/package.nix
+++ b/pkgs/by-name/as/asciinema_3/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3Packages,
   rustPlatform,
+  testers,
 }:
 
 let
@@ -31,6 +32,13 @@ let
 
     strictDeps = true;
 
+    passthru = {
+      tests.version = testers.testVersion {
+        package = self;
+        command = "asciinema --version";
+      };
+    };
+
     meta = {
       homepage = "https://asciinema.org/";
       description = "Terminal session recorder and the best companion of asciinema.org";
