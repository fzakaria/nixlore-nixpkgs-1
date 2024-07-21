From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Sun, 21 Jul 2024 09:51:06 +0000
Message-ID: <328873.patch.f28182d44a7f@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873/commits/f28182d44a7f9e42f9691221a2df0747b2df7ec5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required dependency for recent versions of libvmi.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libkvmi/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/libkvmi/package.nix

diff --git a/pkgs/by-name/li/libkvmi/package.nix b/pkgs/by-name/li/libkvmi/package.nix
new file mode 100644
index 000000000000..cc1a4efe93d6
--- /dev/null
+++ b/pkgs/by-name/li/libkvmi/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  autoreconfHook,
+  autoconf-archive,
+  pkg-config,
+  glib,
+  libuuid,
+}:
+
+stdenv.mkDerivation {
+  pname = "libkvmi";
+  version = "1.1.0-unstable-2023-12-13";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "bitdefender";
+    repo = "libkvmi";
+    rev = "bc80de986bda1b891a1106badf87587bb92dbbb3";
+    hash = "sha256-evYRIwguaKgJ8pMhhKKkSc/65GDYnG6DoYRMSkLjowI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libuuid
+  ];
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    description = "KVM virtual machine introspection library";
+    homepage = "https://github.com/bitdefender/libkvmi";
+    license = lib.licenses.lgpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    mainProgram = "hookguest-libkvmi";
+    outputsToInstall = [ "lib" ];
+  };
+}
