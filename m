From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yubikey-manager-qt: fix detecting inserted yubikey
Date: Wed, 08 Jan 2025 18:57:43 +0000
Message-ID: <372205.patch.b7de017cc693@nixpkgs.nixlore.dev>
In-Reply-To: <372205@nixpkgs.nixlore.dev>
References: <372205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372205/commits/b7de017cc6932c9785e80ddf1fbafa22d34809d3
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #353582

The upload functionality was removed in an upstream dependency, so importing the
types failed and caused an error.

See https://github.com/Yubico/yubikey-manager-qt/issues/364#issuecomment-2578318174
---
 pkgs/tools/misc/yubikey-manager-qt/default.nix   |  2 ++
 .../yubikey-manager-qt/remove-upload-import.diff | 16 ++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff

diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
index 9012e9b59279..1c2fe27433e3 100644
--- a/pkgs/tools/misc/yubikey-manager-qt/default.nix
+++ b/pkgs/tools/misc/yubikey-manager-qt/default.nix
@@ -23,6 +23,8 @@ mkDerivation rec {
     hash = "sha256-6bKeR3UX2DhXGcKJ1bxvT1aLTgCfc+aNo6ckE89NV+I=";
   };
 
+  patches = [ ./remove-upload-import.diff ];
+
   nativeBuildInputs = [
     python3.pkgs.wrapPython
     qmake
diff --git a/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff b/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff
new file mode 100644
index 000000000000..3e22803a3b56
--- /dev/null
+++ b/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff
@@ -0,0 +1,16 @@
+--- a/ykman-gui/py/yubikey.py	2025-01-08 19:42:20.058393985 +0100
++++ b/ykman-gui/py/yubikey.py	2025-01-08 19:44:12.520364702 +0100
+@@ -50,12 +50,10 @@
+ if int(ykman_v.split(".")[0] ) > 4:
+     from yubikit.support import get_name
+     from ykman.device import list_all_devices, scan_devices
+-    from ykman.otp import (
+-    _PrepareUploadFailed as PrepareUploadFailed
+-    , _prepare_upload_key as prepare_upload_key, generate_static_pw)
++    from ykman.otp import generate_static_pw
+ else:
+     from ykman import connect_to_device, scan_devices, get_name
+     from ykman.otp import PrepareUploadFailed, prepare_upload_key, generate_static_pw
+ 
+ from fido2.ctap2 import Ctap2, ClientPin
+ 
