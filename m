From: "m0tholith" <48518572+m0tholith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plymouth-superhot-theme: init at 0.1.0-unstable-2025-05-01
Date: Thu, 01 May 2025 17:38:42 +0000
Message-ID: <403368.patch.efce6bda4dc7@nixpkgs.nixlore.dev>
In-Reply-To: <403368@nixpkgs.nixlore.dev>
References: <403368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403368/commits/efce6bda4dc79424c2e96180e0b285cde0c98443
X-GitHub-Login: m0tholith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plymouth-superhot-theme/package.nix    | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pl/plymouth-superhot-theme/package.nix

diff --git a/pkgs/by-name/pl/plymouth-superhot-theme/package.nix b/pkgs/by-name/pl/plymouth-superhot-theme/package.nix
new file mode 100644
index 000000000000..384679fa9b24
--- /dev/null
+++ b/pkgs/by-name/pl/plymouth-superhot-theme/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "plymouth-superhot-theme";
+  version = "0.1.0-unstable-2025-05-01";
+
+  src = fetchFromGitHub {
+    owner = "m0tholith";
+    repo = "plymouth-superhot-theme";
+    rev = "f81175cecaf76e3da112ffae7dcccd9261c2768c";
+    hash = "sha256-ZNk6VxbULDFAxfyWceHKhFQTeJW4LkGgxTBD3CvUgoM=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/plymouth/themes/superhot
+    cp * $out/share/plymouth/themes/superhot
+    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A plymouth theme that displays the SUPERHOT loading screen.";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ m0tholith ];
+  };
+}
