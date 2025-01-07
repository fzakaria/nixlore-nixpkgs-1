From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] openbsd.getty: copy out gettytab
Date: Tue, 07 Jan 2025 06:32:21 +0000
Message-ID: <371699.patch.07084bf46e2f@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/07084bf46e2f5cf98cbdc43d5c36c28fd09a034a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/getty.nix   | 19 +++++++++++++++++++
 .../bsd/openbsd/pkgs/getty/package.nix        | 13 -------------
 2 files changed, 19 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
 delete mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
new file mode 100644
index 000000000000..b93acd016721
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
@@ -0,0 +1,19 @@
+{
+  mkDerivation,
+  login,
+}:
+mkDerivation {
+  path = "libexec/getty";
+  extraPaths = [ "etc/gettytab" ];
+
+  postPatch = ''
+    substituteInPlace $BSDSRCDIR/libexec/getty/pathnames.h \
+        --replace-fail "/usr/libexec/getty" "$out/bin/getty" \
+        --replace-fail "/usr/bin/login" "${login}/bin/login"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/etc
+    cp $BSDSRCDIR/etc/gettytab $out/etc/gettytab
+  '';
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
deleted file mode 100644
index f646740c7fc4..000000000000
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  mkDerivation,
-  login,
-}:
-mkDerivation {
-  path = "libexec/getty";
-
-  postPatch = ''
-    substituteInPlace $BSDSRCDIR/libexec/getty/pathnames.h \
-        --replace-fail "/usr/libexec/getty" "$out/bin/getty" \
-        --replace-fail "/usr/bin/login" "${login}/bin/login"
-  '';
-}
