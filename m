From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] moralerspace-hwjpdoc: init at 1.1.0
Date: Thu, 30 Jan 2025 22:44:36 +0000
Message-ID: <378144.patch.90e622b0f53b@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/90e622b0f53b38e33a7356c8b6cdaf9e6cc57775
X-GitHub-Login: coat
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
