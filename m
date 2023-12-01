From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: patch pcre2-config shebang
Date: Fri, 01 Dec 2023 17:13:37 +0000
Message-ID: <271486.patch.5f6b3a71930a@nixpkgs.nixlore.dev>
In-Reply-To: <271486@nixpkgs.nixlore.dev>
References: <271486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271486/commits/5f6b3a71930a86583cfb3e931e27b838935f70bd
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index a3ddff888e79..f8fe308bfb70 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     moveToOutput bin/pcre2-config "$dev"
+    patchShebangs $dev/bin/pcre2-config
   '';
 
   meta = with lib; {
