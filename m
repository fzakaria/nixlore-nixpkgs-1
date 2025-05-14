From: "Jennifer Zhou" <jennifer@jezh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] dm-mono: init at 0.0
Date: Wed, 14 May 2025 10:24:24 +0000
Message-ID: <406990.patch.489f342975ec@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/489f342975ec0c6d8672ec353a1086ccedfac0b2
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-mono/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/dm/dm-mono/package.nix

diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
new file mode 100644
index 000000000000..3f1073c85e8b
--- /dev/null
+++ b/pkgs/by-name/dm/dm-mono/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "dm-mono";
+  version = "0.0";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "dm-mono";
+    rev = "57fadabfb200a77de2812540026c249dc3013077";
+    hash = "sha256-Xj6UmvH7tqW6xdobBxuafqc7TB1nrTFwHWv4DaZmwx8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m644 --target $out/share/fonts/truetype -D exports/*.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Monospace typeface";
+    homepage = "https://github.com/googlefonts/dm-mono";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ jennifgcrl ];
+  };
+}
