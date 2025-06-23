From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pinentry_mac: fix build with gettext 0.25
Date: Mon, 23 Jun 2025 16:23:34 +0000
Message-ID: <419316.patch.4989d8703e12@nixpkgs.nixlore.dev>
In-Reply-To: <419316@nixpkgs.nixlore.dev>
References: <419316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419316/commits/4989d8703e12ec3b27b05566d80a5b6f575af776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/mac.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index faef0c0c08ba..d623c4af2895 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  gettextAutoreconfCompatHook,
   libassuan,
   libgpg-error,
   makeBinaryWrapper,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   nativeBuildInputs = [
     autoreconfHook
+    gettextAutoreconfCompatHook
     makeBinaryWrapper
     texinfo
   ];
