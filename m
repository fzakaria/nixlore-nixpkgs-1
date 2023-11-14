From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-se: init at 0.0.5
Date: Tue, 14 Nov 2023 10:18:30 +0000
Message-ID: <267420.patch.e82cfbe255da@nixpkgs.nixlore.dev>
In-Reply-To: <267420@nixpkgs.nixlore.dev>
References: <267420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267420/commits/e82cfbe255da325d7e5318e2c05eb889bc924bf2
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-se/package.nix | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-se/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
new file mode 100644
index 000000000000..33394f583d66
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "age-plugin-se";
+  version = "0.0.5";
+
+  src = fetchzip {
+    url = "https://github.com/remko/age-plugin-se/releases/download/v${version}/age-plugin-se-v${version}-macos.zip";
+    hash = "sha256-hYJu2jhiQtic81nn3GGO8yQUAFwF80xQE+z4eZ75J74=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp age-plugin-se $out/bin/age-plugin-se
+  '';
+
+  meta = with lib; {
+    description = "Age plugin for Apple's Secure Enclave";
+    homepage = "https://github.com/remko/age-plugin-se";
+    maintainers = with maintainers; [ elohmeier ];
+    platforms = platforms.darwin;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
