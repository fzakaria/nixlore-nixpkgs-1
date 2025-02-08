From: "CaliOn2" <K.T.Kraft@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Addition of the zconway program
Date: Sat, 08 Feb 2025 13:52:59 +0000
Message-ID: <380371.patch.24e60e05f55a@nixpkgs.nixlore.dev>
In-Reply-To: <380371@nixpkgs.nixlore.dev>
References: <380371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380371/commits/24e60e05f55a951b3fcd8de81407b6bc330e3a61
X-GitHub-Login: CaliOn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zconway: a terminal conways game of life written in zig
---
 pkgs/by-name/zc/zconway/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/zc/zconway/package.nix

diff --git a/pkgs/by-name/zc/zconway/package.nix b/pkgs/by-name/zc/zconway/package.nix
new file mode 100644
index 000000000000..dd866c5a84d8
--- /dev/null
+++ b/pkgs/by-name/zc/zconway/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  zig,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zconway";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "CaliOn2";
+    repo = pname;
+    rev = "6d54221b8ef2e5ba14dabc619908ca3b784ccdc5";
+    sha256 = "sha256-vlvyfHdSc3BV8m70ozGZLskFwtbYCd02GucYsbDTNdo=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  zigBuildFlags = [ "--release=fast" ];
+
+  dontUseZigCheck = true;
+
+  meta = with lib; {
+    description = "zConway is a Terminal Conway's game of life simulator written in zig";
+    homepage = "https://github.com/github-owner/${pname}";
+    license = licenses.agpl3Plus;
+    platforms = platforms.unix;
+  };
+}
