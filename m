From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1
Date: Fri, 28 Feb 2025 17:20:01 +0000
Message-ID: <385849.patch.41462bcdb049@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849/commits/41462bcdb049392f7401545839b733ebd978f986
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kiwix/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
index 2c9eafb16c11..bc78318d075e 100644
--- a/pkgs/applications/misc/kiwix/default.nix
+++ b/pkgs/applications/misc/kiwix/default.nix
@@ -2,6 +2,7 @@
   lib,
   mkDerivation,
   fetchFromGitHub,
+  nix-update-script,
   libkiwix,
   pkg-config,
   qmake,
@@ -12,15 +13,15 @@
   aria2,
 }:
 
-mkDerivation {
+mkDerivation rec {
   pname = "kiwix";
-  version = "2.3.1-unstable-2024-02-20";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "kiwix";
     repo = "kiwix-desktop";
-    rev = "17ac566b07814aefb1decf108e4ba6d7ad9ef7bc";
-    hash = "sha256-BZzFnQE8/dyZkpY0X3zZ6yC6yLZ002Q/RoDzEhSOa/g=";
+    rev = version;
+    hash = "sha256-B3RcYr/b8pZTJV35BWuqmWbq+C2WkkcwBR0oNaUXPRw=";
   };
 
   nativeBuildInputs = [
@@ -40,6 +41,8 @@ mkDerivation {
     "--prefix PATH : ${lib.makeBinPath [ aria2 ]}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Offline reader for Web content";
     mainProgram = "kiwix-desktop";
