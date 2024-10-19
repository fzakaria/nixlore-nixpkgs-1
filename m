From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshot: include hyprpicker optional dependency
Date: Sat, 19 Oct 2024 17:56:48 +0000
Message-ID: <349829.patch.ff4392fdb80b@nixpkgs.nixlore.dev>
In-Reply-To: <349829@nixpkgs.nixlore.dev>
References: <349829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349829/commits/ff4392fdb80babd44342ddadcc26fd57c49d338c
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshot/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
index 98f94ea5d819..17be2088c727 100644
--- a/pkgs/by-name/hy/hyprshot/package.nix
+++ b/pkgs/by-name/hy/hyprshot/package.nix
@@ -7,6 +7,8 @@
 , slurp
 , wl-clipboard
 , libnotify
+, withFreeze ? true
+, hyprpicker
 , makeWrapper
 }:
 
@@ -28,9 +30,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     install -Dm755 hyprshot -t "$out/bin"
     wrapProgram "$out/bin/hyprshot" \
-      --prefix PATH ":" ${lib.makeBinPath [
+      --prefix PATH ":" ${lib.makeBinPath ([
           hyprland jq grim slurp wl-clipboard libnotify
-        ]}
+        ] ++ lib.optionals withFreeze [ hyprpicker ])}
 
     runHook postInstall
   '';
