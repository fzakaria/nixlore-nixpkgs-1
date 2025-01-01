From: "wintermute" <kjulius@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sewn: init at 0 (unversioned)
Date: Wed, 01 Jan 2025 14:42:48 +0000
Message-ID: <369971.patch.d6d82941612c@nixpkgs.nixlore.dev>
In-Reply-To: <369971@nixpkgs.nixlore.dev>
References: <369971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369971/commits/d6d82941612cd4f40ab38df9e33d9838eee8e918
X-GitHub-Login: wintermute-cell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sewn: init at 0 (unversioned)
---
 maintainers/maintainer-list.nix |  6 ++++
 pkgs/by-name/da/dam/package.nix | 51 +++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/da/dam/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6ac51d6214de..8de0b0a30c98 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24427,6 +24427,12 @@
     githubId = 78392041;
     name = "Winter";
   };
+  winterveil = {
+    name = "winterveil";
+    email = "winterveil.dev@gmail.com";
+    github = "wintermute-cell";
+    githubId = 64093588;
+  };
   wintrmvte = {
     name = "Jakub Lutczyn";
     email = "kubalutczyn@gmail.com";
diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
new file mode 100644
index 000000000000..270d0a604c98
--- /dev/null
+++ b/pkgs/by-name/da/dam/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  wayland-scanner,
+  wayland-protocols,
+  wayland,
+  fcft,
+  pixman,
+  fetchFromGitea,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "dam";
+  version = "0-unstable-2024-11-10";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "sewn";
+    repo = "dam";
+    rev = "be43694a6fdd72273fd9213fe0217c3d72315dbd";
+    hash = "sha256-q4EbQh4OAKYIEbWS2R2yzps0gV/Hj3tljhRhs+JXXGs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    fcft
+    pixman
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Itsy-bitsy dwm-esque bar for river";
+    homepage = "https://codeberg.org/sewn/dam";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ winterveil ];
+  };
+}
