From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bs2b-lv2: init at 1.1.1
Date: Fri, 13 Sep 2024 12:15:32 +0000
Message-ID: <341575.patch.86b74d682a12@nixpkgs.nixlore.dev>
In-Reply-To: <341575@nixpkgs.nixlore.dev>
References: <341575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341575/commits/86b74d682a12d18ef9ba85df32a31c6c2e5147e4
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bs2b-lv2/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/bs/bs2b-lv2/package.nix

diff --git a/pkgs/by-name/bs/bs2b-lv2/package.nix b/pkgs/by-name/bs/bs2b-lv2/package.nix
new file mode 100644
index 000000000000..161522ef32f1
--- /dev/null
+++ b/pkgs/by-name/bs/bs2b-lv2/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  wafHook,
+  libbs2b,
+  lv2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bs2b-lv2";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "nilninull";
+    repo = "bs2b-lv2";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-dOcDPtiKN9Kfs2cdaeDO/GkWrh5tfJSHfiHPBtxJXvc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    wafHook
+  ];
+
+  buildInputs = [
+    libbs2b
+    lv2
+  ];
+
+  meta = with lib; {
+    description = "LV2 plugin for using Bauer stereophonic-to-binaural DSP library";
+    homepage = "https://github.com/nilninull/bs2b-lv2";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ orivej ];
+    platforms = platforms.linux;
+  };
+}
