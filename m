From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i3status-rust: add an attribute to be able to disable notmuch support
Date: Tue, 04 Mar 2025 18:14:15 +0000
Message-ID: <387062.patch.01aaf2a79b7b@nixpkgs.nixlore.dev>
In-Reply-To: <387062@nixpkgs.nixlore.dev>
References: <387062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387062/commits/01aaf2a79b7bd1029bf4c8ef8371d7d208e88c07
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/status-rust.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 273a5900dde4..9058490ff7f0 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -14,6 +14,7 @@
 , pipewire
 , withICUCalendar ? false
 , withPipewire ? true
+, withNotmuch ? true
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,15 +34,16 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config makeWrapper ]
     ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
 
-  buildInputs = [ dbus libpulseaudio notmuch openssl lm_sensors ]
-    ++ (lib.optionals withPipewire [ pipewire ]);
+  buildInputs = [ dbus libpulseaudio openssl lm_sensors ]
+    ++ (lib.optionals withPipewire [ pipewire ])
+    ++ (lib.optionals withNotmuch [ notmuch ]);
 
   buildFeatures = [
-    "notmuch"
     "maildir"
     "pulseaudio"
   ] ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
-  ++ (lib.optionals withPipewire [ "pipewire" ]);
+  ++ (lib.optionals withPipewire [ "pipewire" ])
+  ++ (lib.optionals withNotmuch [ "notmuch" ]);
 
   prePatch = ''
     substituteInPlace src/util.rs \
