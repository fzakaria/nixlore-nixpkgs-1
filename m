From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rdrview: unstable-2021-05-30 -> 0.1.3
Date: Sat, 28 Dec 2024 12:14:21 +0000
Message-ID: <368800.patch.9b9cff0cab21@nixpkgs.nixlore.dev>
In-Reply-To: <368800@nixpkgs.nixlore.dev>
References: <368800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368800/commits/9b9cff0cab21f09a5b74e19dfaa41db00d07f665
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdrview/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rd/rdrview/package.nix b/pkgs/by-name/rd/rdrview/package.nix
index c9327a494430..5a45d695d60e 100644
--- a/pkgs/by-name/rd/rdrview/package.nix
+++ b/pkgs/by-name/rd/rdrview/package.nix
@@ -8,15 +8,15 @@
   installShellFiles,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rdrview";
-  version = "unstable-2021-05-30";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "eafer";
     repo = "rdrview";
-    rev = "444ce3d6efd8989cd6ecfdc0560071b20e622636";
-    sha256 = "02VC8r8PdcAfMYB0/NtbPnhsWatpLQc4mW4TmSE1+zk=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-UFHRsaLGa/jv/S+VXtXIMgLuQUPgqbRgD35bBrJyuZA=";
   };
 
   buildInputs = [
@@ -42,4 +42,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ djanatyn ];
     mainProgram = "rdrview";
   };
-}
+})
