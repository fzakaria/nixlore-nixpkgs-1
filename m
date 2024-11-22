From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sydbox: add updateScript
Date: Fri, 22 Nov 2024 06:14:04 +0000
Message-ID: <358071.patch.4d0df841fd77@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071/commits/4d0df841fd77d98795a62f25eead17e9022415a9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fe4a6a95caf9232f5c162eeeba70ae4de7f30db)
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
