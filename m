From: "sportshead" <me@sportshead.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rp: init at 2.1.4
Date: Sat, 15 Mar 2025 15:05:03 +0000
Message-ID: <390159.patch.e9682d939c08@nixpkgs.nixlore.dev>
In-Reply-To: <390159@nixpkgs.nixlore.dev>
References: <390159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390159/commits/e9682d939c08e700d6f69ff868987b7734053585
X-GitHub-Login: sportshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/0vercl0k/rp/releases/tag/v2.1.4
---
 pkgs/by-name/rp/rp/package.nix | 39 ++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/rp/rp/package.nix

diff --git a/pkgs/by-name/rp/rp/package.nix b/pkgs/by-name/rp/rp/package.nix
new file mode 100644
index 000000000000..7bf1a58aaf73
--- /dev/null
+++ b/pkgs/by-name/rp/rp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+stdenv.mkDerivation rec {
+  pname = "rp";
+  version = "2.1.4";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = lib.optionals (stdenv.isLinux) [ stdenv.cc.libc.static ];
+
+  src = fetchFromGitHub {
+    owner = "0vercl0k";
+    repo = "rp";
+    rev = "a60f8117443e421bb572df890341b5a0f982c267";
+    hash = "sha256-lkyuV+yC3NTsdipyJkoxgh1N8/+15N15nQpjItUgyb0=";
+  };
+  sourceRoot = "${src.name}/src";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp rp-${if stdenv.isDarwin then "osx" else "lin"} $out/bin/rp
+  '';
+
+  meta = with lib; {
+    description = "Fast C++ ROP gadget finder for PE/ELF/Mach-O x86/x64/ARM/ARM64 binaries";
+    homepage = "https://github.com/0vercl0k/rp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sportshead ];
+    platforms = platforms.all;
+    mainProgram = "rp";
+  };
+}
