From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketbase: add passthru.updateScript
Date: Thu, 09 Nov 2023 13:42:51 +0000
Message-ID: <266464.patch.4a59f5a8752c@nixpkgs.nixlore.dev>
In-Reply-To: <266464@nixpkgs.nixlore.dev>
References: <266464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266464/commits/4a59f5a8752c48df6b8ac029b152c7c582652752
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pocketbase/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/pocketbase/default.nix b/pkgs/servers/pocketbase/default.nix
index ec57634a902a..56287e66bbb6 100644
--- a/pkgs/servers/pocketbase/default.nix
+++ b/pkgs/servers/pocketbase/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -32,6 +33,8 @@ buildGoModule rec {
     mv $out/bin/base $out/bin/pocketbase
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Open Source realtime backend in 1 file";
     homepage = "https://github.com/pocketbase/pocketbase";
