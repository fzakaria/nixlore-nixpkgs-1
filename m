From: "Jan Moeller" <jan.moeller0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] updatecli: improve package quality
Date: Thu, 30 May 2024 20:12:18 +0000
Message-ID: <315979.patch.dfd695979f59@nixpkgs.nixlore.dev>
In-Reply-To: <315979@nixpkgs.nixlore.dev>
References: <315979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315979/commits/dfd695979f592273519318b81e265c2ca0685122
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove superfluous use of `pname`
- add `testers.testVersion`
---
 pkgs/by-name/up/updatecli/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index c3999383ba9e..dd60bdf8a166 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -4,6 +4,8 @@
 , fetchFromGitHub
 , nix-update-script
 , installShellFiles
+, testers
+, updatecli
 }:
 
 buildGoModule rec {
@@ -12,7 +14,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "updatecli";
-    repo = pname;
+    repo = "updatecli";
     rev = "v${version}";
     hash = "sha256-sBkTdr4/DqNrCxtaM1tVTx+rQ1dvJ1KwlFvAJHIZCuw=";
   };
@@ -32,7 +34,13 @@ buildGoModule rec {
     "-X github.com/updatecli/updatecli/pkg/core/version.Version=${version}"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = updatecli;
+      command = "updatecli version";
+    };
+  };
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -52,7 +60,7 @@ buildGoModule rec {
       Updatecli is a command-line tool used to define and apply update strategies.
     '';
     homepage = "https://www.updatecli.io";
-    changelog = "https://github.com/updatecli/updatecli/releases/tag/v${version}";
+    changelog = "https://github.com/updatecli/updatecli/releases/tag/${src.rev}";
     license = licenses.asl20;
     mainProgram = "updatecli";
     maintainers = with maintainers; [ croissong ];
