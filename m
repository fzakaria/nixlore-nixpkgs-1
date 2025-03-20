From: "Jason Crevier" <jason@jasoncrevier.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heynote: init at 2.1.3
Date: Thu, 20 Mar 2025 02:43:43 +0000
Message-ID: <391457.patch.18bdc742706c@nixpkgs.nixlore.dev>
In-Reply-To: <391457@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457/commits/18bdc742706cbd09da0e591590695052a1592d8b
X-GitHub-Login: jasoncrevier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heynote/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/he/heynote/package.nix

diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
new file mode 100644
index 000000000000..ed160a6a1823
--- /dev/null
+++ b/pkgs/by-name/he/heynote/package.nix
@@ -0,0 +1,53 @@
+{
+  appimageTools,
+  desktop-file-utils,
+  fetchurl,
+  lib,
+  nix-update-script,
+}:
+let
+  pname = "heynote";
+  version = "2.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/heyman/heynote/releases/download/v${version}/Heynote_${version}_x86_64.AppImage";
+    sha256 = "sha256-O8loDE2GzXQofh3iNQeP5OAWh7i0QCSxl4I++ERcjbU=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit version pname src;
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ desktop-file-utils ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/pixmaps $out/share/licenses/heynote
+    cp ${appimageContents}/heynote.png $out/share/pixmaps/
+    cp ${appimageContents}/heynote.desktop $out
+    # verify binary is present
+    stat $out/bin/heynote
+    desktop-file-install --dir $out/share/applications \
+    --set-key Exec --set-value heynote \
+    --set-key Comment --set-value "Heynote" \
+    --delete-original $out/heynote.desktop
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "heynote";
+    description = "Dedicated scratchpad for developers";
+    homepage = "https://heynote.com/";
+    changelog = "https://github.com/heyman/heynote/releases/v${version}";
+    license = with lib.licenses; [
+      mit
+      commons-clause
+    ];
+    maintainers = with lib.maintainers; [ jasoncrevier ];
+    platforms = lib.platforms.x86_64;
+  };
+}
