From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqruff: init at 0.11.0
Date: Wed, 07 Aug 2024 11:02:59 +0000
Message-ID: <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
In-Reply-To: <332976@nixpkgs.nixlore.dev>
References: <332976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332976/commits/8c98ec9aab22d4319080eebf02f4d8a16a4eac0f
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/sq/sqruff/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqruff/package.nix

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
new file mode 100644
index 000000000000..035b9a6c1046
--- /dev/null
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sqruff";
+  version = "0.11.0";
+  src = fetchurl {
+    url = "https://github.com/quarylabs/sqruff/releases/download/v${finalAttrs.version}/sqruff-linux-x86_64-musl.tar.gz";
+    hash = "sha256-FTBwoOvKHyFXmnpHMdXVBbP7KxY1eSkAodAZtslzhIw=";
+  };
+
+  phases = [
+    "unpackPhase"
+    "installPhase"
+    "patchPhase"
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    install -Dm755 sqruff -t $out/bin
+  '';
+
+  meta = {
+    description = "Fast SQL formatter/linter";
+    license = lib.licenses.asl20;
+    mainProgram = "sqruff";
+    maintainers = with lib.maintainers; [ cafkafk ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
