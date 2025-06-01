From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cockpit: add branding, fix app visibility conditions, add andre4ik3 as maintainer
Date: Sun, 01 Jun 2025 20:50:27 +0000
Message-ID: <413033.patch.1caba3e5d9bd@nixpkgs.nixlore.dev>
In-Reply-To: <413033@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033/commits/1caba3e5d9bdb9532d8b730bddb390157ecb07e4
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/branding.css | 11 +++++++++
 pkgs/by-name/co/cockpit/package.nix  | 34 ++++++++++++++++++++++++++--
 2 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/cockpit/branding.css

diff --git a/pkgs/by-name/co/cockpit/branding.css b/pkgs/by-name/co/cockpit/branding.css
new file mode 100644
index 000000000000..56be3543e95a
--- /dev/null
+++ b/pkgs/by-name/co/cockpit/branding.css
@@ -0,0 +1,11 @@
+#badge {
+    inline-size: 225px;
+    block-size: 80px;
+    background-image: url("logo.png");
+    background-size: contain;
+    background-repeat: no-repeat;
+}
+
+#brand::before {
+    content: "${PRETTY_NAME}";
+}
diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 7243379305ec..31e2c003756b 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -37,6 +37,9 @@
   systemd,
   udev,
   xmlto,
+  # Enables lightweight NixOS branding, replacing the default Cockpit icons
+  withBranding ? true,
+  nixos-icons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -148,6 +151,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     # hardcode libexecdir, I am assuming that cockpit only use it to find it's binaries
     printf 'def get_libexecdir() -> str:\n\treturn "%s"' "$out/libexec" >> src/cockpit/packages.py
+
+    # patch paths used as visibility conditions in apps
+    substituteInPlace pkg/*/manifest.json \
+      --replace-warn '"/usr/bin' '"/run/current-system/sw/bin' \
+      --replace-warn '"/usr/sbin' '"/run/current-system/sw/bin' \
+      --replace-warn '"/usr/share' '"/run/current-system/sw/share' \
+      --replace-warn '"/lib/systemd' '"/run/current-system/sw/lib/systemd'
+
+    # replace reference to system python interpreter, used for e.g. sosreport
+    substituteInPlace pkg/lib/python.ts \
+      --replace-fail /usr/libexec/platform-python ${python3Packages.python.interpreter}
   '';
 
   configureFlags = [
@@ -200,6 +214,19 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/lib/systemd/*/* \
       --replace-warn /bin /run/current-system/sw/bin
 
+    ${lib.optionalString withBranding ''
+      mkdir -p "$out/share/cockpit/branding/nixos"
+      pushd "$out/share/cockpit/branding/nixos"
+
+      icons="${nixos-icons}/share/icons/hicolor"
+      ln -s "$icons/16x16/apps/nix-snowflake.png" favicon.ico
+      ln -s "$icons/256x256/apps/nix-snowflake.png" logo.png
+      ln -s "$icons/256x256/apps/nix-snowflake.png" apple-touch-icon.png
+      cp "${./branding.css}" branding.css
+
+      popd
+    ''}
+
     runHook postFixup
   '';
 
@@ -219,7 +246,7 @@ stdenv.mkDerivation (finalAttrs: {
     export G_MESSAGES_DEBUG=cockpit-ws,cockpit-wrapper,cockpit-bridge
     export PATH=$PATH:$(pwd)
 
-    make check  -j$NIX_BUILD_CORES || true
+    make check -j$NIX_BUILD_CORES || true
     npm run eslint
     npm run stylelint
   '';
@@ -235,6 +262,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cockpit-project.org/";
     changelog = "https://cockpit-project.org/blog/cockpit-${finalAttrs.version}.html";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = with lib.maintainers; [
+      lucasew
+      andre4ik3
+    ];
   };
 })
