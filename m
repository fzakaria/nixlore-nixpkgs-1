From: "Nate Eagleson" <nate@nateeag.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsutils: init at 3.2.6
Date: Tue, 19 Nov 2024 03:21:53 +0000
Message-ID: <357145.patch.60b69732ddc7@nixpkgs.nixlore.dev>
In-Reply-To: <357145@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145/commits/60b69732ddc76c84a6e959dec3f5cdcff5d3cef9
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfsutils/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/hf/hfsutils/package.nix

diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
new file mode 100644
index 000000000000..3aa14303982c
--- /dev/null
+++ b/pkgs/by-name/hf/hfsutils/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+}:
+stdenv.mkDerivation {
+  pname = "hfsutils";
+  version = "3.2.6";
+
+  src = fetchTarball {
+    url = "https://ftp.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-3.2.6.tar.gz";
+    sha256 = "1pv3sw8jhsd1k2bkyy2r3b3mhiijwaa7jyvmaiw50s7dja2wa9qv";
+  };
+
+  preInstall = ''
+    mkdir -p "$out/bin"
+    mkdir -p "$out/man/man1"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    # hformat fails if HOME is not set.
+    export HOME=.
+    dd if=/dev/zero of=disk.hfs bs=1k count=800
+    ls -lha .
+    $out/bin/hformat -l 'Test Disk' disk.hfs
+    mount_output="$($out/bin/hmount disk.hfs)"
+    echo "$mount_output" | grep 'Volume name is "Test Disk"'
+    echo "$mount_output" | grep 'Volume has 803840 bytes free'
+    $out/bin/humount
+    rm disk.hfs
+  '';
+
+  meta = {
+    description = "Utilities for working with HFS filesystems";
+    longDescription = ''
+      A set of utilities for interacting with Apple's MacOS-9-era filesystem, HFS.
+      Useful for extracting data from classic MacOS CD-ROMs and HFS-formatted disk images.
+    '';
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ nateeag ];
+    homepage = "https://www.mars.org/home/rob/proj/hfs/";
+  };
+}
