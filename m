From: "ok-nick" <nick.libraries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linearmouse: init at 0.9.5
Date: Fri, 29 Dec 2023 07:34:18 +0000
Message-ID: <277481.patch.6436834d9caa@nixpkgs.nixlore.dev>
In-Reply-To: <277481@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481/commits/6436834d9caaff07f53c2a8daa65cc7893b2c930
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/linearmouse/default.nix            | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/linearmouse/default.nix

diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
new file mode 100644
index 000000000000..ded58ebff0b0
--- /dev/null
+++ b/pkgs/os-specific/darwin/linearmouse/default.nix
@@ -0,0 +1,50 @@
+{ lib, stdenvNoCC, fetchurl }:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "linearmouse";
+  version = "0.9.5";
+
+  src = fetchurl {
+    url = "https://github.com/linearmouse/linearmouse/releases/download/v${finalAttrs.version}/LinearMouse.dmg";
+    hash = "sha256-T25H2CmDBt3J5zaC8gy87PyJONPsDZpF7S5eksRzgrA=";
+  };
+
+  sourceRoot = "LinearMouse.app";
+
+  # https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873
+  unpackCmd = ''
+    echo "File to unpack: $curSrc"
+    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
+    mnt=$(mktemp -d -t ci-XXXXXXXXXX)
+
+    function finish {
+      echo "Detaching $mnt"
+      /usr/bin/hdiutil detach $mnt -force
+      rm -rf $mnt
+    }
+    trap finish EXIT
+
+    echo "Attaching $mnt"
+    /usr/bin/hdiutil attach -nobrowse -readonly $src -mountpoint $mnt
+
+    # echo "What's in the mount dir"?
+    echo "What is inside?"
+    ls -la $mnt/
+
+    echo "Copying contents"
+    cp -a $mnt/LinearMouse.app "$PWD/"
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/Applications/LinearMouse.app"
+    cp -a ./. "$out/Applications/LinearMouse.app/"
+  '';
+
+  meta = {
+    description = "The mouse and trackpad utility for Mac.";
+    homepage = "https://github.com/linearmouse/linearmouse";
+    license = lib.licenses.mit;
+    mainProgram = "linearmouse";
+    maintainers = [];
+    platforms = lib.platforms.darwin;
+  };
+})
