From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pop-launcher: prefer --replace-fail for substituteInPlace
Date: Mon, 26 Aug 2024 12:07:32 +0000
Message-ID: <337457.patch.cb504bdf7e4c@nixpkgs.nixlore.dev>
In-Reply-To: <337457@nixpkgs.nixlore.dev>
References: <337457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337457/commits/cb504bdf7e4c23bfcda2021c3c6873596d160426
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pop-launcher/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
index b8e614485a29..4f2a6e382fd3 100644
--- a/pkgs/applications/misc/pop-launcher/default.nix
+++ b/pkgs/applications/misc/pop-launcher/default.nix
@@ -18,15 +18,15 @@ rustPlatform.buildRustPackage rec {
 
   postPatch = ''
     substituteInPlace src/lib.rs \
-        --replace '/usr/lib/pop-launcher' "$out/share/pop-launcher"
+        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
     substituteInPlace plugins/src/scripts/mod.rs \
-        --replace '/usr/lib/pop-launcher' "$out/share/pop-launcher"
+        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
     substituteInPlace plugins/src/calc/mod.rs \
-        --replace 'Command::new("qalc")' 'Command::new("${libqalculate}/bin/qalc")'
+        --replace-fail 'Command::new("qalc")' 'Command::new("${libqalculate}/bin/qalc")'
     substituteInPlace plugins/src/find/mod.rs \
-        --replace 'spawn("fd")' 'spawn("${fd}/bin/fd")'
+        --replace-fail 'spawn("fd")' 'spawn("${fd}/bin/fd")'
     substituteInPlace plugins/src/terminal/mod.rs \
-        --replace '/usr/bin/gnome-terminal' 'gnome-terminal'
+        --replace-fail '/usr/bin/gnome-terminal' 'gnome-terminal'
   '';
 
   cargoHash = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
