From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] moralerspace: init at 1.1.0
Date: Fri, 24 Jan 2025 16:55:03 +0000
Message-ID: <376440.patch.7327b47e938f@nixpkgs.nixlore.dev>
In-Reply-To: <376440@nixpkgs.nixlore.dev>
References: <376440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376440/commits/7327b47e938f9ce5d16a9166c7b80c78b70ced1d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moralerspace/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/mo/moralerspace/package.nix

diff --git a/pkgs/by-name/mo/moralerspace/package.nix b/pkgs/by-name/mo/moralerspace/package.nix
new file mode 100644
index 000000000000..baaf309226cb
--- /dev/null
+++ b/pkgs/by-name/mo/moralerspace/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  _experimental-update-script-combinators,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "moralerspace";
+  version = "1.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/Moralerspace_v${finalAttrs.version}.zip";
+    hash = "sha256-sItgkidfmOPKtMx8+eaVFn8hK9cRxYShIsNXTh5dJfk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/moralerspace
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (nix-update-script {
+      attrPath = "moralerspace-hw";
+      extraArgs = [ "--version=skip" ];
+    })
+    (nix-update-script {
+      attrPath = "moralerspace-hwjpdoc";
+      extraArgs = [ "--version=skip" ];
+    })
+    (nix-update-script {
+      attrPath = "moralerspace-hwnf";
+      extraArgs = [ "--version=skip" ];
+    })
+    (nix-update-script {
+      attrPath = "moralerspace-jpdoc";
+      extraArgs = [ "--version=skip" ];
+    })
+    (nix-update-script {
+      attrPath = "moralerspace-nf";
+      extraArgs = [ "--version=skip" ];
+    })
+  ];
+
+  meta = {
+    description = "Composite font of Monaspace and IBM Plex Sans JP";
+    homepage = "https://github.com/yuru7/moralerspace";
+    changelog = "https://github.com/yuru7/moralerspace/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ natsukium ];
+    platforms = lib.platforms.all;
+  };
+})
