From: "hatredholder" <rattlingserpent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: 0.2.0 -> 1.1.0
Date: Thu, 23 Nov 2023 12:20:20 +0000
Message-ID: <269434.patch.0ee02499f336@nixpkgs.nixlore.dev>
In-Reply-To: <269434@nixpkgs.nixlore.dev>
References: <269434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269434/commits/0ee02499f336c1f0652f3c7bc885c608615a9ae1
X-GitHub-Login: hatredholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update ldflags version variable

Co-authored-by: Mostly Void <dit7ya@users.noreply.github.com>
---
 pkgs/tools/misc/mods/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/mods/default.nix b/pkgs/tools/misc/mods/default.nix
index ecb306d4aef6..1900619c6d44 100644
--- a/pkgs/tools/misc/mods/default.nix
+++ b/pkgs/tools/misc/mods/default.nix
@@ -8,18 +8,18 @@
 
 buildGoModule rec {
   pname = "mods";
-  version = "0.2.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "mods";
     rev = "v${version}";
-    hash = "sha256-jOvXT/KAfSN9E4ZgntCbTu05VJu1jhGtv6gEgLStd98=";
+    hash = "sha256-ZWH3YuN1cmdw96/HVzsp1u70ziUfupUeBjJiNI5a538=";
   };
 
-  vendorHash = "sha256-GNGX8dyTtzRSUznEV/do1H7GEf6nYf0w+CLCZfkktfg=";
+  vendorHash = "sha256-PgaxqfgtwBYnzyL2F/OPJP1rdmLOtBCTKEPhMgvC6XA=";
 
-  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
+  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
   passthru = {
     updateScript = gitUpdater {
@@ -40,3 +40,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ dit7ya ];
   };
 }
+
