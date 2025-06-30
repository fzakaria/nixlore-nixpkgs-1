From: "kkflt" <lolbri34423@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dam: init at 0-unstable-2025-04-20
Date: Mon, 30 Jun 2025 14:27:41 +0000
Message-ID: <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
In-Reply-To: <421263@nixpkgs.nixlore.dev>
References: <421263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421263/commits/d4f30bd00bb31d72b69436d4d202d98605901d4f
X-GitHub-Login: kkflt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dam/package.nix | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/da/dam/package.nix

diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
new file mode 100644
index 000000000000..1da35a77f2e3
--- /dev/null
+++ b/pkgs/by-name/da/dam/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitea,
+  lib,
+  stdenv,
+  pkg-config,
+  wayland-protocols,
+  wayland-scanner,
+  wayland,
+  fcft,
+  pixman,
+  patches ? [ ],
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dam";
+  version = "0-unstable-2025-04-20";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "sewn";
+    repo = "dam";
+    rev = "ed8e349067";
+    hash = "sha256-+DozBpc3vMQ/Wmp5WuYuL00lWCFQLUGMGPwtWiBZdqc=";
+    fetchSubmodules = true;
+  };
+
+  inherit patches;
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
+  installFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://codeberg.org/sewn/dam";
+    description = "Itsy-bitsy dwm-esque bar for river";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kkflt ];
+    platforms = lib.platforms.linux;
+  };
+})
