From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-cloud-sdk: remove obsolete patch after gsutils bump
Date: Sun, 19 Jan 2025 20:01:11 +0000
Message-ID: <375140.patch.9590805ff652@nixpkgs.nixlore.dev>
In-Reply-To: <375140@nixpkgs.nixlore.dev>
References: <375140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375140/commits/9590805ff652428f1c168ae33addb6e49b7279f4
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix |  2 --
 .../gsutil-revert-version-constraint.patch    | 21 -------------------
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/gsutil-revert-version-constraint.patch

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 8c4c33f2d686..8c2c62c12862 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation rec {
     ./gcloud-path.patch
     # Disable checking for updates for the package
     ./gsutil-disable-updates.patch
-    # Revert patch including extended Python version constraint
-    ./gsutil-revert-version-constraint.patch
   ];
 
   installPhase = ''
diff --git a/pkgs/tools/admin/google-cloud-sdk/gsutil-revert-version-constraint.patch b/pkgs/tools/admin/google-cloud-sdk/gsutil-revert-version-constraint.patch
deleted file mode 100644
index 616e904cae4f..000000000000
--- a/pkgs/tools/admin/google-cloud-sdk/gsutil-revert-version-constraint.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/platform/gsutil/gsutil.py b/platform/gsutil/gsutil.py
-index 30b8a5ac..a02f0ba5 100755
---- a/platform/gsutil/gsutil.py
-+++ b/platform/gsutil/gsutil.py
-@@ -27,14 +27,8 @@ import warnings
- # TODO: gsutil-beta: Distribute a pylint rc file.
- 
- ver = sys.version_info
--if (ver.major == 2 and ver.minor < 7) or (ver.major == 3 and (ver.minor < 5 or ver.minor > 11)):
--  sys.exit(
--    "Error: gsutil requires Python version 2.7 or 3.5-3.11, but a different version is installed.\n"
--    "You are currently running Python {}.{}\n"
--    "Follow the steps below to resolve this issue:\n"
--    "\t1. Switch to Python 3.5-3.11 using your Python version manager or install an appropriate version.\n"
--    "\t2. If you are unsure how to manage Python versions, visit [https://cloud.google.com/storage/docs/gsutil_install#specifications] for detailed instructions.".format(ver.major, ver.minor)
--  )
-+if (ver.major == 2 and ver.minor < 7) or (ver.major == 3 and ver.minor < 5):
-+  sys.exit('gsutil requires python 2.7 or 3.5+.')
- 
- # setup a string to load the correct httplib2
- if sys.version_info.major == 2:
