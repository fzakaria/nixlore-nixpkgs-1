From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beon: init at 2024-02-26
Date: Wed, 28 Aug 2024 08:08:05 +0000
Message-ID: <337890.patch.f7a50a06ddf5@nixpkgs.nixlore.dev>
In-Reply-To: <337890@nixpkgs.nixlore.dev>
References: <337890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337890/commits/f7a50a06ddf533140b184853b1e3c9d3914a9006
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, this is the font used in the styleguide for the WHY2025 hacker camp.
---
 pkgs/by-name/be/beon/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/be/beon/package.nix

diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
new file mode 100644
index 000000000000..068ae8da78a9
--- /dev/null
+++ b/pkgs/by-name/be/beon/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  mkfontdir,
+  mkfontscale,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "beon";
+  version = "2024-02-26";
+
+  src = fetchFromGitHub {
+    owner = "noirblancrouge";
+    repo = "Beon";
+    rev = "c0379c80a3b7d01532413f43f49904b2567341ac";
+    hash = "sha256-jBLVVykHFJamOVF6GSRnQqYixqOrw5K1oV1B3sl4Zoc=";
+  };
+
+  nativeBuildInputs = [
+    mkfontscale
+    mkfontdir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -v fonts/ttf/Beon-Regular.ttf $out/share/fonts/truetype/Beon-Regular.ttf
+    cd $out/share/fonts
+    mkfontdir
+    mkfontscale
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Neon stencil typeface";
+    homepage = "https://noirblancrouge.com/fonts/beon-display";
+    changelog = "https://github.com/noirblancrouge/Beon#changelog";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ raboof ];
+    platforms = lib.platforms.all;
+  };
+}
