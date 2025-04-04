From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: additional closure cleanup for darwin
Date: Fri, 04 Apr 2025 03:23:52 +0000
Message-ID: <395917.patch.7bdcd453f2ce@nixpkgs.nixlore.dev>
In-Reply-To: <395917@nixpkgs.nixlore.dev>
References: <395917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395917/commits/7bdcd453f2ceee0da7f334b0b743f9a595a6f0eb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk, libcanberra, glvnd, pulseaudio, gsettings - none are used on
Darwin. Neither Wayland variables are needed on the platform.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../networking/browsers/firefox/wrapper.nix   | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 3cc7dc962cc2..64cc87a62425 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -49,7 +49,7 @@ let
       wmClass ? applicationName,
       nativeMessagingHosts ? [ ],
       pkcs11Modules ? [ ],
-      useGlvnd ? true,
+      useGlvnd ? (!isDarwin),
       cfg ? config.${applicationName} or { },
 
       ## Following options are needed for extra prefs & policies
@@ -109,13 +109,13 @@ let
             zlib
           ]
         )
-        ++ lib.optional (config.pulseaudio or true) libpulseaudio
+        ++ lib.optional (config.pulseaudio or (!isDarwin)) libpulseaudio
         ++ lib.optional alsaSupport alsa-lib
         ++ lib.optional sndioSupport sndio
         ++ lib.optional jackSupport libjack2
         ++ lib.optional smartcardSupport opensc
         ++ pkcs11Modules
-        ++ gtk_modules;
+        ++ lib.optionals (!isDarwin) gtk_modules;
       gtk_modules = [ libcanberra-gtk3 ];
 
       # Darwin does not rename bundled binaries
@@ -289,7 +289,7 @@ let
         lndir
         jq
       ];
-      buildInputs = [ browser.gtk3 ];
+      buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
 
       makeWrapperArgs =
         [
@@ -298,11 +298,6 @@ let
           ":"
           "${finalAttrs.libs}"
 
-          "--suffix"
-          "GTK_PATH"
-          ":"
-          "${lib.concatStringsSep ":" finalAttrs.gtk_modules}"
-
           "--suffix"
           "PATH"
           ":"
@@ -319,6 +314,12 @@ let
           "--set"
           "MOZ_ALLOW_DOWNGRADE"
           "1"
+        ]
+        ++ lib.optionals (!isDarwin) [
+          "--suffix"
+          "GTK_PATH"
+          ":"
+          "${lib.concatStringsSep ":" finalAttrs.gtk_modules}"
 
           "--suffix"
           "XDG_DATA_DIRS"
@@ -457,8 +458,11 @@ let
             oldExe="$executablePrefix/.${applicationName}"-old
             mv "$executablePath" "$oldExe"
           fi
-
+        ''
+        + lib.optionalString (!isDarwin) ''
           appendToVar makeWrapperArgs --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+        ''
+        + ''
           concatTo makeWrapperArgs oldWrapperArgs
 
           makeWrapper "$oldExe" "$out/${finalBinaryPath}" "''${makeWrapperArgs[@]}"
