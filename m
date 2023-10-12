From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: blivet: init at 3.8.1
Date: Thu, 12 Oct 2023 01:47:14 +0000
Message-ID: <260572.patch.5c431d3e3d6f@nixpkgs.nixlore.dev>
In-Reply-To: <260572@nixpkgs.nixlore.dev>
References: <260572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260572/commits/5c431d3e3d6fe88ad21d257fca118eaefdf173ae
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/blivet/default.nix | 53 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/filesystems/blivet/default.nix

diff --git a/pkgs/tools/filesystems/blivet/default.nix b/pkgs/tools/filesystems/blivet/default.nix
new file mode 100644
index 000000000000..e05907443df0
--- /dev/null
+++ b/pkgs/tools/filesystems/blivet/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, fetchPypi
+, gobject-introspection
+, libblockdev
+, libbytesize
+, parted
+, python3
+}:
+
+let
+  pname = "blivet";
+  version = "3.8.1";
+in
+python3.pkgs.buildPythonApplication {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-cvgE1/lA24lzGj1eFSFR8w6GZaaZLUoMclzWZK9VNKU=";
+  };
+
+  # FIXME: unable to make tests work.
+  # ValueError: Namespace BlockDev not available
+  # Relevant Issue: https://github.com/storaged-project/blivet/issues/894
+  doCheck = false;
+
+  # checkPhase = ''
+  #   runHook preCheck
+  #   make test
+  #   runHook postCheck
+  # '';
+
+  propagatedBuildInputs = [
+    gobject-introspection
+    libblockdev
+    libbytesize
+    parted
+  ] ++ (with python3.pkgs; [
+    six
+    pyaml
+    pyparted
+    pygobject3
+  ]);
+
+  meta = with lib; {
+    description = "A python module for configuration of block devices";
+    homepage = "https://github.com/storaged-project/blivet";
+    license = with lib.licenses; [ lgpl2Plus gpl2Plus ];
+    maintainers = with maintainers; [ jfvillablanca ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93bd824f09fb..ef9181396f50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3561,6 +3561,8 @@ with pkgs;
 
   blackmagic-desktop-video = callPackage ../tools/video/blackmagic-desktop-video { };
 
+  blivet = callPackage ../tools/filesystems/blivet { };
+
   blockbench-electron = callPackage ../applications/graphics/blockbench-electron { };
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
