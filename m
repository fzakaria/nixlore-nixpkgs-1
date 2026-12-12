From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] translate-shell: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:41 +0000
Message-ID: <601313.patch.f96c79a672b1@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/f96c79a672b1819f15524a680041cd8c2c76feff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/translate-shell/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tr/translate-shell/package.nix b/pkgs/by-name/tr/translate-shell/package.nix
index 7f9449e8f70c..e3b057ac211b 100644
--- a/pkgs/by-name/tr/translate-shell/package.nix
+++ b/pkgs/by-name/tr/translate-shell/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   curl,
   fribidi,
@@ -23,8 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ILXE8cSrivYqMruE+xtNIInLdwdRfMX5dneY9Nn12Uk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of trans
+  buildInputs = [ bashNonInteractive ];
+
   installFlags = [ "PREFIX=$(out)" ];
 
   postInstall = ''
