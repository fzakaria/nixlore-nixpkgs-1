From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vifm: set mainProgram = vifm
Date: Sun, 09 Feb 2025 08:27:53 +0000
Message-ID: <380559.patch.9714d4fec2c9@nixpkgs.nixlore.dev>
In-Reply-To: <380559@nixpkgs.nixlore.dev>
References: <380559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380559/commits/9714d4fec2c96d6ff4fd93b899e2710e3c66144b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `vifm-full` can't be ran as:

    $ nix run -f. vifm-full
    error: unable to execute '...-vifm-full-0.14/bin/vifm-full': No such file or directory

With the change both of the above run fine:

    $ nix run -f. vifm
    $ nix run -f. vifm-full
---
 pkgs/by-name/vi/vifm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vifm/package.nix b/pkgs/by-name/vi/vifm/package.nix
index 0a2e023a46d5..2110a038fd3d 100644
--- a/pkgs/by-name/vi/vifm/package.nix
+++ b/pkgs/by-name/vi/vifm/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Vi-like file manager${lib.optionalString isFullPackage "; Includes support for optional features"}";
+    mainProgram = "vifm";
     maintainers = with maintainers; [ raskin ];
     platforms = if mediaSupport then platforms.linux else platforms.unix;
     license = licenses.gpl2;
