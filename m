From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roboto-flex: init at 3.200
Date: Tue, 05 Nov 2024 15:07:43 +0000
Message-ID: <353851.patch.b3c4badad7e2@nixpkgs.nixlore.dev>
In-Reply-To: <353851@nixpkgs.nixlore.dev>
References: <353851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353851/commits/b3c4badad7e20ca2a8bd7d9134a0cad8ac709468
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The roboto font repository has not been update since 2017, and
recently it has been archived.

Roboto Flex is its continuation, in a brand new repository.

See https://github.com/googlefonts/roboto-flex for more information.

Maintainers of packages that depend on roboto should consider
migrating them to using roboto-flex.
---
 pkgs/by-name/ro/roboto-flex/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ro/roboto-flex/package.nix

diff --git a/pkgs/by-name/ro/roboto-flex/package.nix b/pkgs/by-name/ro/roboto-flex/package.nix
new file mode 100644
index 000000000000..22d0d854adac
--- /dev/null
+++ b/pkgs/by-name/ro/roboto-flex/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "roboto-flex";
+  version = "3.200";
+
+  src = fetchzip {
+    url = "https://github.com/googlefonts/roboto-flex/releases/download/${version}/roboto-flex-fonts.zip";
+    stripRoot = false;
+    hash = "sha256-p8BvE4f6zQLygl49hzYTXXVQFZEJjrlfUvjNW+miar4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 roboto-flex-fonts/fonts/variable/*.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/googlefonts/roboto-flex";
+    description = "Google Roboto Flex family of fonts";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.romildo ];
+  };
+}
