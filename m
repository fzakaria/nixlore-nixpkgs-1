From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbsdgames: init at 5-unstable-2023-03-13
Date: Sun, 08 Sep 2024 14:44:51 +0000
Message-ID: <340530.patch.deff7c8eef49@nixpkgs.nixlore.dev>
In-Reply-To: <340530@nixpkgs.nixlore.dev>
References: <340530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340530/commits/deff7c8eef49c094afac18c17033735b36843dcd
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbsdgames/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/nb/nbsdgames/package.nix

diff --git a/pkgs/by-name/nb/nbsdgames/package.nix b/pkgs/by-name/nb/nbsdgames/package.nix
new file mode 100644
index 000000000000..552694601833
--- /dev/null
+++ b/pkgs/by-name/nb/nbsdgames/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nbsdgames";
+  version = "5-unstable-2023-03-13";
+
+  src = fetchFromGitHub {
+    owner = "abakh";
+    repo = "nbsdgames";
+    rev = "b7530749f7d7cc1aba9dcf202543ed6f638592f8";
+    hash = "sha256-/GK2FVV/JKh+bU/FSnY6Hr3PWxSr5CW8XerfGF+FPls=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [ ncurses ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+    "GAMES_DIR=bin"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  postInstall = ''
+    installManPage man/*
+  '';
+
+  meta = {
+    description = "A package of 18 text-based modern games";
+    homepage = "https://github.com/abakh/nbsdgames";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ sarcasticadmin ];
+    mainProgram = "nbsdgames";
+    platforms = lib.platforms.all;
+  };
+})
