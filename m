From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: 12.7.4 -> 12.7.7
Date: Mon, 07 Jul 2025 11:22:13 +0000
Message-ID: <423176.patch.b5e05fdd98f9@nixpkgs.nixlore.dev>
In-Reply-To: <423176@nixpkgs.nixlore.dev>
References: <423176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423176/commits/b5e05fdd98f982d5d2044eec66477fc2a01528fc
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/sy/sysstat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index 20c9537a24e5..26345b355872 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -6,15 +6,15 @@
   bzip2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sysstat";
-  version = "12.7.4";
+  version = "12.7.7";
 
   src = fetchFromGitHub {
     owner = "sysstat";
     repo = "sysstat";
-    tag = "v${version}";
-    hash = "sha256-ELmSzWnJ8vGwGPwY/5MFp/2gQhMXMjNG4bHtCplfQSc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A0ja5/AtRNaXRXCXG2sJsvWrHPePgIIy/+rF+F7RvqI=";
   };
 
   buildInputs = [ gettext ];
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.hensoko ];
   };
-}
+})
