From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saman_ttf: init at 1.001
Date: Thu, 19 Jun 2025 05:16:53 +0000
Message-ID: <418061.patch.6df26a5244e1@nixpkgs.nixlore.dev>
In-Reply-To: <418061@nixpkgs.nixlore.dev>
References: <418061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418061/commits/6df26a5244e1a255dc5946e02f2293c7f10c1c34
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/sa/saman_ttf/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sa/saman_ttf/package.nix

diff --git a/pkgs/by-name/sa/saman_ttf/package.nix b/pkgs/by-name/sa/saman_ttf/package.nix
new file mode 100644
index 000000000000..931a5d863cbd
--- /dev/null
+++ b/pkgs/by-name/sa/saman_ttf/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "saman_ttf";
+  version = "1.001";
+
+  src = fetchurl {
+    url = "https://github.com/tcgumus/saman/releases/download/v${finalAttrs.version}/SamanDere-Regular.ttf";
+    hash = "sha256-hLlo4qtxL1RDiA9PpRvo2F7rdCVGPs2G8NHKydLfJXU=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src $out/share/fonts/truetype/SamanDere-Regular.ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Medium contrast sans serif font for web use";
+    homepage = "https://github.com/tcgumus/saman";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gigahawk ];
+  };
+})
