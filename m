From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] triforce-lv2: init at 0.2.0
Date: Mon, 24 Mar 2025 14:26:33 +0000
Message-ID: <392722.patch.b884414475a4@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/b884414475a496124eb6f0d3902c3db9ae0afc97
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f382b2f16d87b6f9089844583f90be6054c0bfe)
---
 pkgs/by-name/tr/triforce-lv2/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/tr/triforce-lv2/package.nix

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
new file mode 100644
index 000000000000..f6f156347537
--- /dev/null
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "triforce-lv2";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "chadmed";
+    repo = "triforce";
+    rev = version;
+    hash = "sha256-Rv4FHDmmTELYwrxfWDt/TghspLQBGgiREaq3KV98EQY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ltrvwvrzRPtgB4y/TeIHhIQdWAfo2NHTeDYvDqTuPXE=";
+
+  installPhase = ''
+    export LIBDIR=$out/lib
+    mkdir -p $LIBDIR
+
+    make
+    make install
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/chadmed/triforce";
+    description = "Minimum Variance Distortionless Response adaptive beamformer for the microphone array found in some Apple Silicon laptops";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ yuka ];
+    platforms = platforms.linux;
+  };
+}
