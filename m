From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] msfpc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:10:36 +0000
Message-ID: <601253.patch.9f382828740b@nixpkgs.nixlore.dev>
In-Reply-To: <601253@nixpkgs.nixlore.dev>
References: <601253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601253/commits/9f382828740ba874c05f7a40273a976ff880c4a7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msfpc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ms/msfpc/package.nix b/pkgs/by-name/ms/msfpc/package.nix
index dd2babc2b75b..35067d6cb868 100644
--- a/pkgs/by-name/ms/msfpc/package.nix
+++ b/pkgs/by-name/ms/msfpc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   metasploit,
   curl,
   inetutils,
@@ -20,10 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "UIdE0oSaNu16pf+M96x8AnNju88hdzokv86wm8uBYDQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  # Shebang of msfpc
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
