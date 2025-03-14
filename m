From: "Vlad Petrov" <oss@ejiek.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anakron: init at 0.3.1
Date: Fri, 14 Mar 2025 15:17:45 +0000
Message-ID: <389852.patch.6a0dfad3eace@nixpkgs.nixlore.dev>
In-Reply-To: <389852@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852/commits/6a0dfad3eace140aa8b38c081d32b4eb907067cb
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anakron/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/an/anakron/package.nix

diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
new file mode 100644
index 000000000000..cf4babb295e6
--- /dev/null
+++ b/pkgs/by-name/an/anakron/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  xorg,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "anakron";
+  version = "0.3.1";
+
+  src = fetchzip {
+    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${version}/ANAKRON-release_v${version}.zip";
+    hash = "sha256-YggeGSFc+NoDUZjV/cEhQGUR278f97X+WpcDLY66iqg";
+  };
+
+  nativeBuildInputs = [ xorg.mkfontscale ];
+
+  installPhase = ''
+    runHook preInstall
+
+    misc="$out/share/fonts/misc"
+    install -D -m 644 *.{bdf,otb,pcf} -t "$misc"
+    install -D -m 644 *.psfu -t "$out/share/consolefonts"
+    install -D -m 644 *.ttf -t "$out/share/fonts/truetype"
+
+    # create fonts.dir so NixOS xorg module adds to fp
+    mkfontdir "$misc"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Thicc retrofuturistic bitmap font made for the modern screen";
+    homepage = "https://github.com/molarmanful/ANAKRON";
+    changelog = "https://github.com/molarmanful/ANAKRON/releases/tag/v${version}";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      ejiektpobehuk
+    ];
+  };
+}
