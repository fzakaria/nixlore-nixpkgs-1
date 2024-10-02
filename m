From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngs: init at 0.2.16
Date: Wed, 02 Oct 2024 08:32:52 +0000
Message-ID: <345886.patch.e39ded7a1a62@nixpkgs.nixlore.dev>
In-Reply-To: <345886@nixpkgs.nixlore.dev>
References: <345886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345886/commits/e39ded7a1a623a84938f0f5620acb521e9e4e5ed
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngs/package.nix | 73 +++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ng/ngs/package.nix

diff --git a/pkgs/by-name/ng/ngs/package.nix b/pkgs/by-name/ng/ngs/package.nix
new file mode 100644
index 000000000000..4961d56aa9d3
--- /dev/null
+++ b/pkgs/by-name/ng/ngs/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchurl,
+  fetchFromGitHub,
+  pkg-config,
+  libffi,
+  pandoc,
+  pcre,
+  json_c,
+  boehmgc,
+}:
+
+let
+  version = "0.2.16";
+  peg-homepage = "http://piumarta.com/software/peg/";
+  peg-pname = "peg";
+  peg-version = "0.1.19";
+  # peg v0.1.20 (latest) causes a compilation error against syntax.legs
+  # ref: https://github.com/ngs-lang/ngs/issues/662
+  peg-0-1-19 = stdenv.mkDerivation {
+    pname = peg-pname;
+    version = peg-version;
+    src = fetchurl {
+      url = "${peg-homepage}/${peg-pname}-${peg-version}.tar.gz";
+      sha256 = "sha256-ABPdg6Zzl3hEWmS87T10ufUMB1U/hupDMzrl+rXCu7Q=";
+    };
+    preBuild = "makeFlagsArray+=( PREFIX=$out )";
+    meta = {
+      homepage = peg-homepage;
+      license = lib.licenses.mit;
+    };
+  };
+  src = fetchFromGitHub {
+    owner = "ngs-lang";
+    repo = "ngs";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hIjhy62HB5WyT3VUZP+kZWhE9PdP1cT4lGMEQiFIZdI=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "ngs";
+  inherit version src;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libffi
+    pandoc
+    peg-0-1-19
+    pcre
+    json_c
+    boehmgc
+  ];
+
+  postPatch = ''
+    patchShebangs build-scripts
+  '';
+
+  meta = {
+    description = "Next Generation Shell (NGS)";
+    homepage = "https://ngs-lang.org/";
+    changelog = "https://github.com/ngs-lang/ngs/releases/tag/${src.rev}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    mainProgram = "ngs";
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
