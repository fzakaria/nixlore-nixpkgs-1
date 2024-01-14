From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] add kuyen-icon-theme to pkgs/by-name
Date: Sun, 14 Jan 2024 06:28:26 +0000
Message-ID: <280874.patch.2d034f7bf2c4@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/2d034f7bf2c4b64b2cf827663e3bde478e987868
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuyen-icon-theme/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kuyen-icon-theme/package.nix

diff --git a/pkgs/by-name/ku/kuyen-icon-theme/package.nix b/pkgs/by-name/ku/kuyen-icon-theme/package.nix
new file mode 100644
index 000000000000..b49c88a73f9b
--- /dev/null
+++ b/pkgs/by-name/ku/kuyen-icon-theme/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenvNoCC, fetchFromGitLab }:
+
+stdenvNoCC.mkDerivation {
+  pname = "kuyen-icon-theme";
+  version = "0-unstable-2024-01-27";
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "kuyen-icons";
+    rev = "9fc6c0e4";
+    hash = "sha256-6BK6+6CZhcPgDNuBIF9cYXGwS414NlL+KvRdsDzziaQ=";
+  };
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+  
+    mkdir -p $out/share/icons/kuyen-icons
+    cp -r * $out/share/icons/kuyen-icons
+    
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A colourful flat theme designed for Plasma Desktop";
+    homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
+    changelog = "https://gitlab.com/froodo_alexis/kuyen-icons/-/releases";
+    license = licenses.cc-by-nc-sa-30;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ iamanaws ];
+  };
+}
\ No newline at end of file
