From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootterm: init at 0.5
Date: Fri, 01 Nov 2024 18:37:38 +0000
Message-ID: <352951.patch.d90f320eb26d@nixpkgs.nixlore.dev>
In-Reply-To: <352951@nixpkgs.nixlore.dev>
References: <352951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352951/commits/d90f320eb26dd0f744e060b594175b7ff5479cc5
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootterm/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootterm/package.nix

diff --git a/pkgs/by-name/bo/bootterm/package.nix b/pkgs/by-name/bo/bootterm/package.nix
new file mode 100644
index 000000000000..d5eab948805e
--- /dev/null
+++ b/pkgs/by-name/bo/bootterm/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bootterm";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "wtarreau";
+    repo = "bootterm";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AYpO2Xcd51B2qVUWoyI190BV0pIdA3HfuQJPzJ4yT/U=";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "${finalAttrs.meta.mainProgram} -V";
+    };
+  };
+
+  meta = {
+    description = "Simple, reliable and powerful terminal to ease connection to serial ports";
+    longDescription = ''
+      BootTerm is a simple, reliable and powerful terminal designed to
+      ease connection to ephemeral serial ports as found on various SBCs,
+      and typically USB-based ones.
+    '';
+    homepage = "https://github.com/wtarreau/bootterm";
+    license = lib.licenses.mit;
+    mainProgram = "bt";
+    maintainers = with lib.maintainers; [ deadbaed ];
+    platforms = lib.platforms.unix;
+  };
+})
