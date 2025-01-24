From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] moralerspace-hw: init at 1.1.0
Date: Fri, 24 Jan 2025 16:55:04 +0000
Message-ID: <376440.patch.2d5c9fa7ff7e@nixpkgs.nixlore.dev>
In-Reply-To: <376440@nixpkgs.nixlore.dev>
References: <376440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376440/commits/2d5c9fa7ff7ea4c6eae219ae38457a8e571c466e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moralerspace-hw/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/mo/moralerspace-hw/package.nix

diff --git a/pkgs/by-name/mo/moralerspace-hw/package.nix b/pkgs/by-name/mo/moralerspace-hw/package.nix
new file mode 100644
index 000000000000..4438c390136a
--- /dev/null
+++ b/pkgs/by-name/mo/moralerspace-hw/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  moralerspace,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "moralerspace-hw";
+  inherit (moralerspace) version meta;
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceHW_v${finalAttrs.version}.zip";
+    hash = "sha256-V02Lp7bWKjUGhFJ5fOTVrk74ei0T5UtITQeHZ4OHytw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/moralerspace-hw
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (moralerspace) updateScript;
+  };
+})
