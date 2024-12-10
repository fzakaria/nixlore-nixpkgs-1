From: "oidro" <31112680+oidro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brygada-1918: init at 3.006
Date: Tue, 10 Dec 2024 00:53:21 +0000
Message-ID: <363767.patch.3d1f09578cd9@nixpkgs.nixlore.dev>
In-Reply-To: <363767@nixpkgs.nixlore.dev>
References: <363767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363767/commits/3d1f09578cd9d759c71eecb107fd639f3ee5ef8c
X-GitHub-Login: oidro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brygada-1918/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/br/brygada-1918/package.nix

diff --git a/pkgs/by-name/br/brygada-1918/package.nix b/pkgs/by-name/br/brygada-1918/package.nix
new file mode 100644
index 000000000000..8ca7ca8f5069
--- /dev/null
+++ b/pkgs/by-name/br/brygada-1918/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "brygada-1918";
+  version = "3.006";
+
+  src = fetchFromGitHub {
+    owner = "kosmynkab";
+    repo = "Brygada-1918";
+    rev = "8325dc36ca87b8c7b8909c3e048fe90fd7e46c4b";
+    hash = "sha256-ePehnBYFlm+iExf2Sy25PsIWvtHlys2hcCZ4cHT+H1k=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/fonts/opentype fonts/otf/*.otf
+    install -Dm444 -t $out/share/fonts/truetype fonts/ttf/*.ttf
+    install -Dm444 -t $out/share/fonts/variable fonts/variable/*.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Digital revival of the Brygada serif typeface";
+    homepage = "https://brygada1918.eu/";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ oidro ];
+  };
+}
