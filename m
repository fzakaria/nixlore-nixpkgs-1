From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licensedigger: init at 0-unstable-2024-08-28
Date: Wed, 28 Aug 2024 08:34:41 +0000
Message-ID: <337896.patch.fcbfdce5a80d@nixpkgs.nixlore.dev>
In-Reply-To: <337896@nixpkgs.nixlore.dev>
References: <337896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337896/commits/fcbfdce5a80dacc7f0f17227663d1991d8dc1802
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/licensedigger/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/licensedigger/package.nix

diff --git a/pkgs/by-name/li/licensedigger/package.nix b/pkgs/by-name/li/licensedigger/package.nix
new file mode 100644
index 000000000000..6536648e1963
--- /dev/null
+++ b/pkgs/by-name/li/licensedigger/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenv,
+  cmake,
+  kdePackages,
+  libsForQt5,
+}:
+stdenv.mkDerivation {
+  pname = "licensedigger";
+  version = "0-unstable-2024-08-28";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "SDK";
+    repo = "licensedigger";
+    rev = "cc4b24d3fb67afa8fb0a9ef61210588958eaf0f5";
+    hash = "sha256-/ZEja+iDx0lVkJaLshPd1tZD4ZUspVeFHY1TNXjr4qg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+    libsForQt5.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Tools to convert existing license headers to SPDX compliant headers";
+    homepage = "https://invent.kde.org/sdk/licensedigger";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
