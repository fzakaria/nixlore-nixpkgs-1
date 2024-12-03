From: "Travis" <travis@travgm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dclock: init at 0.1.0
Date: Tue, 03 Dec 2024 22:25:41 +0000
Message-ID: <361576.patch.56da44bfe917@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576/commits/56da44bfe91704cfda4d4146aa8bcd7e86be29db
X-GitHub-Login: travgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dclock/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dc/dclock/package.nix

diff --git a/pkgs/by-name/dc/dclock/package.nix b/pkgs/by-name/dc/dclock/package.nix
new file mode 100644
index 000000000000..8e5f277cfdfe
--- /dev/null
+++ b/pkgs/by-name/dc/dclock/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  haskellPackages,
+}:
+
+haskellPackages.mkDerivation {
+  pname = "dclock";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "travgm";
+    repo = "dclock";
+    rev = "main";
+    sha256 = "sha256-IJsbEg1dFiyIJSlVWy8x+tsa49YxLK8mNkJESFyUQoU=";
+  };
+
+  isLibrary = false;
+  isExecutable = true;
+  jailbreak = true;
+  doCheck = false;
+
+  executableHaskellDepends = with haskellPackages; [
+    base
+    QuickCheck
+    ansi-terminal
+    hspec
+    hspec-discover
+    lens
+    machines
+    optparse-applicative
+    text
+    time
+    process
+  ];
+
+  description = "Decimal clock that breaks your day into a 1000 decimal minutes";
+  homepage = "https://github.com/travgm/dclock";
+  license = lib.licenses.mit;
+  maintainers = with lib.maintainers; [ travgm ];
+  mainProgram = "dclock";
+}
