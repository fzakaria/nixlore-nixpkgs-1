From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] openbsd.getty: Fix paths
Date: Tue, 07 Jan 2025 06:32:20 +0000
Message-ID: <371699.patch.ba828700e58a@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/ba828700e58af49345a799f57a4e7fa995d7359e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
index baa50c998235..f646740c7fc4 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
@@ -1,6 +1,13 @@
 {
   mkDerivation,
+  login,
 }:
 mkDerivation {
   path = "libexec/getty";
+
+  postPatch = ''
+    substituteInPlace $BSDSRCDIR/libexec/getty/pathnames.h \
+        --replace-fail "/usr/libexec/getty" "$out/bin/getty" \
+        --replace-fail "/usr/bin/login" "${login}/bin/login"
+  '';
 }
