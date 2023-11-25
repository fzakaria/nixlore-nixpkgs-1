From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: add patches for CVE-2023-5002
Date: Sat, 25 Nov 2023 17:03:40 +0000
Message-ID: <269943.patch.24760bb23c83@nixpkgs.nixlore.dev>
In-Reply-To: <269943@nixpkgs.nixlore.dev>
References: <269943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269943/commits/24760bb23c8380a53e42822cbea69a1bea9f1cad
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pgadmin/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 7e0ed163d93a..9984c7c24df6 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -2,6 +2,7 @@
 , python3
 , fetchFromGitHub
 , fetchYarnDeps
+, fetchpatch
 , zlib
 , nixosTests
 , postgresqlTestHook
@@ -43,6 +44,22 @@ pythonPackages.buildPythonApplication rec {
   format = "setuptools";
 
   patches = [
+    (fetchpatch {
+      name = "CVE-2023-5002.part-1.patch";
+      url = "https://github.com/pgadmin-org/pgadmin4/commit/02ecc82e73f12e84e54c3947ada943d80f746c87.patch";
+      excludes = [ "docs/en_US/release_notes_7_7.rst" ];
+      hash = "sha256-9a7X+UtHOMB2GgOvup0IgEbRgJu/mAcmTvc1GOrs1Vg=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-5002.part-2.patch";
+      url = "https://github.com/pgadmin-org/pgadmin4/commit/35f05e49b3632a0a674b9b36535a7fe2d93dd0c2.patch";
+      hash = "sha256-OHco1of/1BPKewDFvkxGZWEx7uazzZs9vr0ziDf7zhM=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-5002.part-3.patch";
+      url = "https://github.com/pgadmin-org/pgadmin4/commit/3b616b2fb1cf0dc31933aec751aea8ec266e5bcc.patch";
+      hash = "sha256-EhpnAdWN8yfVmUv2JxQT1hIcV6mJxxFcsSFwxXX0qYw=";
+    })
     # Expose setup.py for later use
     ./expose-setup.py.patch
     # check for permission of /etc/pgadmin/config_system and don't fail
