From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shiori: 1.5.5 -> 1.6.0
Date: Sun, 17 Mar 2024 13:53:13 +0000
Message-ID: <296657.patch.86e5874117b8@nixpkgs.nixlore.dev>
In-Reply-To: <296657@nixpkgs.nixlore.dev>
References: <296657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296657/commits/86e5874117b860b2a8867088d891765b50259c27
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove use of rec by moving pname and version in a let block
---
 pkgs/servers/web-apps/shiori/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/shiori/default.nix b/pkgs/servers/web-apps/shiori/default.nix
index f4a1872ca93d..1e5d69e16f00 100644
--- a/pkgs/servers/web-apps/shiori/default.nix
+++ b/pkgs/servers/web-apps/shiori/default.nix
@@ -1,10 +1,13 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
-buildGoModule rec {
+let
   pname = "shiori";
-  version = "1.5.5";
+  version = "1.6.0";
+in
+buildGoModule {
+  inherit pname version;
 
-  vendorHash = "sha256-suWdtqf5IZntEVD+NHGD6RsL1tjcGH9vh5skISW+aCc=";
+  vendorHash = "sha256-LLiBRsh9HsadeHQh4Yvops1r2GfjtvQKt5ZelQnPGdI=";
 
   doCheck = false;
 
@@ -12,7 +15,7 @@ buildGoModule rec {
     owner = "go-shiori";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-kGPvCYvLLixEH9qih/F3StUyGPqlKukTWLSw41+Mq8E=";
+    sha256 = "sha256-Jb73qah5v6fOkapETQ42t0VqbYCEcRy5r7cS6eLVjRM=";
   };
 
   passthru.tests = {
