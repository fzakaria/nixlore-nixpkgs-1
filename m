From: "Adithya Nair" <adtya@adtya.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smc-manjari: init at 2.200
Date: Tue, 31 Oct 2023 08:19:48 +0000
Message-ID: <264540.patch.ff3e0cccdb92@nixpkgs.nixlore.dev>
In-Reply-To: <264540@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540/commits/ff3e0cccdb9209070c786ddf1641881377947610
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smc-manjari/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sm/smc-manjari/package.nix

diff --git a/pkgs/by-name/sm/smc-manjari/package.nix b/pkgs/by-name/sm/smc-manjari/package.nix
new file mode 100644
index 000000000000..1038167b8346
--- /dev/null
+++ b/pkgs/by-name/sm/smc-manjari/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  python3Packages,
+  gnumake,
+  truetype ? false,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "smc-manjari";
+  version = "2.200";
+
+  src = fetchFromGitLab {
+    group = "smc";
+    owner = "fonts";
+    repo = "manjari";
+    rev = "Version${version}";
+    hash = "sha256-B3EI6rrZyhc3xJuVIDVIjLrjJmFoFzHIwVV/4EBQv1s=";
+  };
+
+  nativeBuildInputs = [
+    gnumake
+    python3Packages.fontmake
+  ];
+
+  buildFlags = [ "otf" ] ++ lib.optional truetype "ttf";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/fonts/opentype build/*.otf
+    ${lib.optionalString truetype "install -Dm444 -t $out/share/fonts/truetype build/*.ttf"}
+
+    install -Dm644 -t $out/etc/fonts/conf.d *.conf
+
+    install -Dm644 -t $out/share/doc/${pname}-${version} OFL.txt FONTLOG.md
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://smc.org.in/fonts/manjari";
+    description = "Manjari Malayalam Typeface";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ adtya ];
+  };
+}
