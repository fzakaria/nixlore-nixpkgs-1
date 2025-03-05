From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: Make "notmuch" support optional
Date: Wed, 05 Mar 2025 14:01:34 +0000
Message-ID: <387302.patch.bf90882e7577@nixpkgs.nixlore.dev>
In-Reply-To: <387302@nixpkgs.nixlore.dev>
References: <387302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387302/commits/bf90882e7577e4d55aea3a69cf0d44ccfa8578d5
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling the "notmuch" feature pulls in a bunch of additional
dependencies, which might not be desirable.

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 .../window-managers/i3/status-rust.nix             | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 273a5900dde4..c652ddda6c23 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -13,6 +13,7 @@
 , iproute2
 , pipewire
 , withICUCalendar ? false
+, withNotmuch ? true
 , withPipewire ? true
 }:
 
@@ -33,15 +34,14 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config makeWrapper ]
     ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
 
-  buildInputs = [ dbus libpulseaudio notmuch openssl lm_sensors ]
+  buildInputs = [ dbus libpulseaudio openssl lm_sensors ]
+    ++ (lib.optionals withNotmuch [ notmuch ])
     ++ (lib.optionals withPipewire [ pipewire ]);
 
-  buildFeatures = [
-    "notmuch"
-    "maildir"
-    "pulseaudio"
-  ] ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
-  ++ (lib.optionals withPipewire [ "pipewire" ]);
+  buildFeatures = [ "maildir" "pulseaudio" ]
+    ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
+    ++ (lib.optionals withNotmuch [ "notmuch" ])
+    ++ (lib.optionals withPipewire [ "pipewire" ]);
 
   prePatch = ''
     substituteInPlace src/util.rs \
