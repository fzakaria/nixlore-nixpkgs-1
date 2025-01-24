From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] moralerspace-hwjpdoc: init at 1.1.0
Date: Fri, 24 Jan 2025 16:55:05 +0000
Message-ID: <376440.patch.de2e4df83447@nixpkgs.nixlore.dev>
In-Reply-To: <376440@nixpkgs.nixlore.dev>
References: <376440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376440/commits/de2e4df834474c30aa05a75e91d2d7914add62b1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/moralerspace-hwjpdoc/package.nix       | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix

diff --git a/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix b/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix
new file mode 100644
index 000000000000..ad5938447a3f
--- /dev/null
+++ b/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  moralerspace,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "moralerspace-hwjpdoc";
+  inherit (moralerspace) version meta;
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceHWJPDOC_v${finalAttrs.version}.zip";
+    hash = "sha256-rYDx3MMjxnmp/o6nRc5/bIEkwvMP9gmwm6R//3KwoLk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/moralerspace-hwjpdoc
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (moralerspace) updateScript;
+  };
+})
