From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] moralerspace-jpdoc: init at 1.1.0
Date: Fri, 24 Jan 2025 16:55:07 +0000
Message-ID: <376440.patch.4f28426f5e4f@nixpkgs.nixlore.dev>
In-Reply-To: <376440@nixpkgs.nixlore.dev>
References: <376440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376440/commits/4f28426f5e4ff1ebe6f660f0d38650f7dc083572
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mo/moralerspace-jpdoc/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/mo/moralerspace-jpdoc/package.nix

diff --git a/pkgs/by-name/mo/moralerspace-jpdoc/package.nix b/pkgs/by-name/mo/moralerspace-jpdoc/package.nix
new file mode 100644
index 000000000000..66897d80990e
--- /dev/null
+++ b/pkgs/by-name/mo/moralerspace-jpdoc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  moralerspace,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "moralerspace-jpdoc";
+  inherit (moralerspace) version meta;
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceJPDOC_v${finalAttrs.version}.zip";
+    hash = "sha256-oeTRnDSp9sbicMmaybX7xue1u7dSpAqUv8XTOUrzEjE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/moralerspace-jpdoc
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (moralerspace) updateScript;
+  };
+})
