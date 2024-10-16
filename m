From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beedii: init at 1.0.0
Date: Wed, 16 Oct 2024 17:30:02 +0000
Message-ID: <349097.patch.176d86712b01@nixpkgs.nixlore.dev>
In-Reply-To: <349097@nixpkgs.nixlore.dev>
References: <349097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349097/commits/176d86712b014681412ae2e89c70fdbb85086fab
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beedii/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/be/beedii/package.nix

diff --git a/pkgs/by-name/be/beedii/package.nix b/pkgs/by-name/be/beedii/package.nix
new file mode 100644
index 000000000000..3a21a13296aa
--- /dev/null
+++ b/pkgs/by-name/be/beedii/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "beedii";
+
+  # 1.2.0 does not include font files.
+  # https://github.com/webkul/beedii/issues/1
+  version = "1.0.0";
+
+  src = fetchzip {
+    url = "https://github.com/webkul/beedii/releases/download/v${version}/beedii.zip";
+    hash = "sha256-MefkmWl7LdhQiePpixKcatoIeOTlrRaO3QA9xWAxJ4Q=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 Fonts/*.ttf -t $out/share/fonts/truetype/${pname}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free Hand Drawn Emoji Font";
+    homepage = "https://github.com/webkul/beedii";
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+  };
+}
