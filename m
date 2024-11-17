From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sydbox: add updateScript
Date: Sun, 17 Nov 2024 20:05:24 +0000
Message-ID: <356793.patch.3fe4a6a95caf@nixpkgs.nixlore.dev>
In-Reply-To: <356793@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793/commits/3fe4a6a95caf9232f5c162eeeba70ae4de7f30db
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 48c7e215d38d..7d38dd72debb 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   libseccomp,
   mandoc,
+  nix-update-script,
   pkg-config,
   rustPlatform,
   scdoc,
@@ -62,6 +63,10 @@ rustPlatform.buildRustPackage rec {
     make $makeFlags install-{man,vim}
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "seccomp-based application sandbox";
     homepage = "https://sydbox.exherbo.org/";
