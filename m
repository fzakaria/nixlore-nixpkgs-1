From: "paaradiso" <paaradiso@swag.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] move autoscroll flag from makeDesktopItem to wrapProgramShell
Date: Sat, 15 Mar 2025 15:32:31 +0000
Message-ID: <390166.patch.25a2a3b93626@nixpkgs.nixlore.dev>
In-Reply-To: <390166@nixpkgs.nixlore.dev>
References: <390166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390166/commits/25a2a3b93626b764bde6a0ad7b91814cc17fb055
X-GitHub-Login: paaradiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/linux.nix          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 2d15e7bd461a..ef77a66f3bb4 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -174,6 +174,7 @@ stdenv.mkDerivation rec {
         "''${gappsWrapperArgs[@]}" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
+        ${lib.strings.optionalString enableAutoscroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
         --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
         --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
         --run "${lib.getExe disableBreakingUpdates}"
@@ -209,9 +210,7 @@ stdenv.mkDerivation rec {
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec =
-      binaryName
-      + lib.strings.optionalString enableAutoscroll " --enable-blink-features=MiddleClickAutoscroll";
+    exec = binaryName;
     icon = pname;
     inherit desktopName;
     genericName = meta.description;
