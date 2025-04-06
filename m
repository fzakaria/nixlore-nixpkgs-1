From: "j-pap" <205946337+j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 04:57:42 +0000
Message-ID: <396483.patch.282ac84f7b13@nixpkgs.nixlore.dev>
In-Reply-To: <396483@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483/commits/282ac84f7b1316b05ca91c8ba3e87b6a60b0e3dd
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fr/framework-plymouth/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fr/framework-plymouth/package.nix

diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
new file mode 100644
index 000000000000..88c024814316
--- /dev/null
+++ b/pkgs/by-name/fr/framework-plymouth/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  fetchFromSourcehut,
+  lib,
+  imagemagick,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "framework-plymouth";
+  version = "0-unstable-2021-12-20";
+
+  src = fetchFromSourcehut {
+    owner = "~jameskupke";
+    repo = "framework-plymouth-theme";
+    rev = "b801f5bbf41df1cd3d1edeeda31d476ebf142f67";
+    hash = "sha256-TuD+qHQ6+csK33oCYKfWRtpqH6AmYqvZkli0PtFm8+8=";
+  };
+
+  nativeBuildInputs = [
+    imagemagick
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/share/plymouth/themes
+    cp -r framework/ "$out"/share/plymouth/themes
+    for image in "$out"/share/plymouth/themes/framework/throbber*.png; do
+      [[ -e "$image" ]] || break
+      magick "$image" -resize 25% "$image";
+    done
+    sed -i '{
+      8s/3/2/     # decrease title font size from 30 to 20
+      11s/382/8/  # move dialog to .8 of screen
+      13s/382/3/  # move title to .3 of screen
+      15s/5/8/    # move logo to .8 of screen
+      28s/^/UseFirmwareBackground=true\n/  # display uefi logo @ boot
+      31s/^/UseFirmwareBackground=true\n/  # display uefi logo @ shutdown
+      34s/^/UseFirmwareBackground=true\n/  # display uefi logo @ reboot
+    }' "$out"/share/plymouth/themes/framework/framework.plymouth
+    sed -i "s@/usr/@$out/@" "$out"/share/plymouth/themes/framework/framework.plymouth
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plymouth boot theme with animated Framework logo";
+    longDescription = ''
+      Framework's gear icon spins near the bottom of the screen, while also
+      enabling their UEFI firmware logo to be displayed in the middle.
+    '';
+    homepage = "https://git.sr.ht/~jameskupke/framework-plymouth-theme";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ j-pap ];
+    platforms = lib.platforms.linux;
+  };
+}
