From: "Alab Melendres" <alabmelendres@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] martian-grotesk: init at 1.0.0
Date: Sat, 21 Jun 2025 21:59:59 +0000
Message-ID: <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
In-Reply-To: <418853@nixpkgs.nixlore.dev>
References: <418853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418853/commits/ada3b47b1641c42a9424a7e30155e919c6698e02
X-GitHub-Login: iamthenoname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ma/martian-grotesk/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/martian-grotesk/package.nix

diff --git a/pkgs/by-name/ma/martian-grotesk/package.nix b/pkgs/by-name/ma/martian-grotesk/package.nix
new file mode 100644
index 000000000000..82024e80b3bc
--- /dev/null
+++ b/pkgs/by-name/ma/martian-grotesk/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "martian-grotesk";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "evilmartians";
+    repo = "grotesk";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-uz3otulwnLKArUFLdraWXL93hpIYiJf5kgZ+7cYB2RE=";
+  };
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/opentype/ ./fonts/otf/*.otf
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Free and open-source variable sans-serif font from Evil Martians";
+    homepage = "https://github.com/evilmartians/grotesk";
+    changelog = "https://github.com/evilmartians/grotesk/raw/v${finalAttrs.version}/Changelog.md";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+  };
+})
