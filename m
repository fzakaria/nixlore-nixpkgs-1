From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] add antu-icon-theme to pkgs/by-name
Date: Sun, 14 Jan 2024 06:28:27 +0000
Message-ID: <280874.patch.6dd3dfba8026@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/6dd3dfba80269c3edd01ec2a303f911f97ea64c3
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antu-icon-theme/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/an/antu-icon-theme/package.nix

diff --git a/pkgs/by-name/an/antu-icon-theme/package.nix b/pkgs/by-name/an/antu-icon-theme/package.nix
new file mode 100644
index 000000000000..6fa609c8b2ce
--- /dev/null
+++ b/pkgs/by-name/an/antu-icon-theme/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenvNoCC, fetchFromGitLab }:
+
+stdenvNoCC.mkDerivation {
+  pname = "antu-icon-theme";
+  version = "0-unstable-2024-01-23";
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "antu-icons";
+    rev = "279be277";
+    hash = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
+  };
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+    
+    mkdir -p $out/share/icons/antu-icons
+    cp -r * $out/share/icons/antu-icons
+    
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A smooth icon theme designed for Plasma Desktop";
+    homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
+    changelog = "https://gitlab.com/froodo_alexis/Antu-icons/-/releases";
+    license = licenses.cc-by-nc-sa-30;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ iamanaws ];
+  };
+}
\ No newline at end of file
