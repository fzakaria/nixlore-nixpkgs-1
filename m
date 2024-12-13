From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] Add ascii Weather
Date: Fri, 13 Dec 2024 17:37:31 +0000
Message-ID: <364975.patch.05d31ad9162c@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/05d31ad9162c95bf9a7485141fff4dfe0a732011
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An extensible terminal screensaver displaying weather inspired by rain.c
---
 pkgs/by-name/as/ascii-weather/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/as/ascii-weather/package.nix

diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
new file mode 100644
index 000000000000..3728b82ce9f1
--- /dev/null
+++ b/pkgs/by-name/as/ascii-weather/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  gcc,
+  gnumake,
+  lib,
+  ncurses,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  name = "ascii-weather";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "asciiWeather";
+    rev = "70bf111647d064c3fcd0fe672b9fa697f4d060e4";
+    hash = "sha256-Dcosx6iEnvFCMrmUS7gSLg8re5zl1BXWX/Nu6hr4Pgw=";
+  };
+  buildInputs = [gcc gnumake ncurses];
+  buildPhase = "make build";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ascii-weather $out/bin
+  '';
+  meta = with lib; {
+    description = "An ascii screensaver displaying different weather types";
+    homepage = "https://github.com/NewDawn0/asciiWeather";
+    license = licenses.mit;
+    maintainers = [NewDawn0];
+    platforms = platforms.all;
+  };
+}
