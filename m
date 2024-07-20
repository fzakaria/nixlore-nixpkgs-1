From: "Yael" <contact@yael.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ppfetch: init at 0.6.0
Date: Sat, 20 Jul 2024 22:53:01 +0000
Message-ID: <328764.patch.ceb2d0c69346@nixpkgs.nixlore.dev>
In-Reply-To: <328764@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764/commits/ceb2d0c6934681449d330fb305a28989a0560c01
X-GitHub-Login: yael333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding yet another system information tool, this time focusing on
color, pride and portability in mind.
---
 pkgs/by-name/pp/ppfetch/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pp/ppfetch/package.nix

diff --git a/pkgs/by-name/pp/ppfetch/package.nix b/pkgs/by-name/pp/ppfetch/package.nix
new file mode 100644
index 000000000000..9adf5c779b23
--- /dev/null
+++ b/pkgs/by-name/pp/ppfetch/package.nix
@@ -0,0 +1,29 @@
+{ stdenvNoCC, lib, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ppfetch";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "yael333";
+    repo = "ppfetch";
+    rev = finalAttrs.version;
+    hash = "sha256-cyBBOIXRXTydPmA/sGTRu9ktXGj+KLE6r6b7PqoAa50=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm555 -t $out/bin ppfetch
+  '';
+
+  meta = with lib; {
+    description = "Colorful and prideful system info tool";
+    homepage = "https://github.com/yael333/ppfetch";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ yael ];
+    mainProgram = "ppfetch";
+  };
+})
