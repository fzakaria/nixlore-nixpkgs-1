From: "Gabe Dunn" <gabe@gabedunn.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-hyprcursor: init at 0-unstable-2024-09-20
Date: Fri, 09 May 2025 00:25:54 +0000
Message-ID: <405422.patch.22de08be00e4@nixpkgs.nixlore.dev>
In-Reply-To: <405422@nixpkgs.nixlore.dev>
References: <405422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405422/commits/22de08be00e4e11f82a2aaa6c0d50ae7cd6a6198
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimix-hyprcursor/package.nix | 45 ++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/vi/vimix-hyprcursor/package.nix

diff --git a/pkgs/by-name/vi/vimix-hyprcursor/package.nix b/pkgs/by-name/vi/vimix-hyprcursor/package.nix
new file mode 100644
index 000000000000..38e2a3469811
--- /dev/null
+++ b/pkgs/by-name/vi/vimix-hyprcursor/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  hyprcursor,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "vimix-hyprcursor";
+  version = "0-unstable-2024-09-20";
+
+  src = fetchFromGitHub {
+    owner = "BlackFuffey";
+    repo = "vimix-hyprcursor";
+    rev = "c2314d02e9dfe592c4c1281bbf2c8d5873fb03e9";
+    hash = "sha256-j7towY9u6AIoKqsq/X6BIssrfpY+lhAibBvIUcjc6dk=";
+  };
+
+  buildInputs = [ hyprcursor ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/icons
+
+    hyprcursor-util --create $src/src/Vimix-normal --output $out/share/icons
+    hyprcursor-util --create $src/src/Vimix-white --output $out/share/icons
+
+    mv $out/share/icons/{theme_,}Vimix\ Cursors
+    mv $out/share/icons/{theme_,}Vimix\ Cursor\ White
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Vimix theme for Hyprcursor";
+    homepage = "https://github.com/BlackFuffey/vimix-hyprcursor";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ redxtech ];
+  };
+}
