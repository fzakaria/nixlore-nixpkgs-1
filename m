From: "souxd" <souxd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deutex: init at 5.2.3 new file: pkgs/by-name/de/deutex/package.nix
Date: Sat, 08 Mar 2025 00:12:16 +0000
Message-ID: <388088.patch.da8870c6ec0d@nixpkgs.nixlore.dev>
In-Reply-To: <388088@nixpkgs.nixlore.dev>
References: <388088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388088/commits/da8870c6ec0dfa4583f50d0be4ec293996df5bca
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deutex/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/de/deutex/package.nix

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
new file mode 100644
index 000000000000..610a0dc4704f
--- /dev/null
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, libpng
+}:
+
+stdenv.mkDerivation rec {
+  pname = "deutex";
+  version = "5.2.3";
+
+  src = fetchFromGitHub {
+    owner = "Doom-Utils";
+    repo = "${pname}";
+    rev = "v${version}";
+    hash = "sha256-wDAlwOtupkYv6y4fQPwL/PVOhh7wqORnjxV22kmON+U=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libpng
+  ];
+
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r src/deutex $out/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/Doom-Utils/deutex/";
+    description = "WAD composer for Doom, Heretic, Hexen, and Strife";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+  };
+}
