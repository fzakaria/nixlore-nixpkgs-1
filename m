From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] relive: init at 1.0.4687
Date: Wed, 27 Mar 2024 00:21:00 +0000
Message-ID: <299343.patch.c015fbcf33dd@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343/commits/c015fbcf33dd62b04c03c8697df30d45ecd078d0
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relive/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/re/relive/package.nix

diff --git a/pkgs/by-name/re/relive/package.nix b/pkgs/by-name/re/relive/package.nix
new file mode 100644
index 000000000000..20adbc0c9cbb
--- /dev/null
+++ b/pkgs/by-name/re/relive/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, cmake
+, fluidsynth
+, glew
+, gnome
+, libX11
+, libXrandr
+, libXinerama
+, libXext
+, SDL2
+}:
+
+stdenv.mkDerivation(finalAttrs:{
+  pname = "relive";
+  version = "1.0.4687";
+
+  src = fetchFromGitHub {
+    owner = "AliveTeam";
+    repo = "alive_reversing";
+    rev = "appveyor_${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-4dZ4efxqdK/MJauQwQVBiz/AeqeCnEDNYwOKbDzU1gY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    fluidsynth
+    glew
+    libX11
+    libXrandr
+    libXinerama
+    libXext
+    SDL2
+    gnome.zenity
+  ];
+
+  meta = with lib;{
+    description = "Re-implementation of Oddworld: Abe's Exoddus and Oddworld: Abe's Oddysee ";
+    homepage = "https://github.com/AliveTeam/alive_reversing";
+    maintainers = with maintainers; [ ByteSudoer ];
+    license = licenses.mit;
+    mainProgram = "relive";
+  };
+})
