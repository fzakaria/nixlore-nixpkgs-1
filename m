From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] spectre-meltdown-checker: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:48 +0000
Message-ID: <600997.patch.34224b4ece57@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/34224b4ece57ab731517423207a32e03da52465a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectre-meltdown-checker/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
index 89436c5d092c..adfbae8b7ee1 100644
--- a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
+++ b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   binutils-unwrapped,
   coreutils,
   fetchFromGitHub,
@@ -26,8 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /bin/echo ${coreutils}/bin/echo
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  # Shebang of the wrapped spectre-meltdown-checker
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
