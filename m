From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap-cli: 0-unstable-2024-02-24 -> 0-unstable-2024-11-11
Date: Sat, 18 Jan 2025 23:27:13 +0000
Message-ID: <374905.patch.6641525d8b66@nixpkgs.nixlore.dev>
In-Reply-To: <374905@nixpkgs.nixlore.dev>
References: <374905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374905/commits/6641525d8b66c03fb9d210e139af31ee11b9c9eb
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap-cli/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
index 737ecded6f8c..71872a916407 100644
--- a/pkgs/by-name/ll/lldap-cli/package.nix
+++ b/pkgs/by-name/ll/lldap-cli/package.nix
@@ -7,18 +7,21 @@
   gnugrep,
   gnused,
   jq,
+  lldap,
+  unixtools,
   curl,
   makeWrapper,
+  unstableGitUpdater,
 }:
 stdenv.mkDerivation {
   pname = "lldap-cli";
-  version = "0-unstable-2024-02-24";
+  version = "0-unstable-2024-11-11";
 
   src = fetchFromGitHub {
     owner = "Zepmann";
     repo = "lldap-cli";
-    rev = "d1fe50006c4a3a1796d4fb2d73d8c8dcfc875fd5";
-    hash = "sha256-ZKRTYdgtOfV7TgpaVKLhYrCttYvB/bUexMshmmF8NyY=";
+    rev = "2a80dc47c334c88faf3000b45c631bc2cea09906";
+    hash = "sha256-uk7SOiQmUYtoJnihSnPsu/7Er4wXX4xvPboJaNSMjkM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -42,15 +45,19 @@ stdenv.mkDerivation {
       --prefix PATH : ${
         lib.makeBinPath [
           bash
+          unixtools.column
           coreutils
           gnugrep
           gnused
           jq
+          lldap # Needed for lldap_set_password
           curl
         ]
       }
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Command line tool for managing LLDAP";
     longDescription = ''
