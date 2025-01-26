From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hauk: init at 1.7.0
Date: Sun, 26 Jan 2025 17:41:40 +0000
Message-ID: <377050.patch.fbf3d2edf784@nixpkgs.nixlore.dev>
In-Reply-To: <377050@nixpkgs.nixlore.dev>
References: <377050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377050/commits/fbf3d2edf7840e0b75893c88d0f4fa13d003d5ec
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hauk/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ha/hauk/package.nix

diff --git a/pkgs/by-name/ha/hauk/package.nix b/pkgs/by-name/ha/hauk/package.nix
new file mode 100644
index 000000000000..178c9c458433
--- /dev/null
+++ b/pkgs/by-name/ha/hauk/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hauk";
+  version = "1.7.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "bilde2910";
+    repo = "Hauk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aV8a0aOFUMvdTLCJNQGtFv1ToszreDoPSh1mVa1FE5c=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/
+    cp -R ./backend-php/* $out/
+    cp -R ./frontend/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fully open source, self-hosted location sharing service";
+    homepage = "https://github.com/bilde2910/Hauk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hlad ];
+    platforms = lib.platforms.unix;
+  };
+})
