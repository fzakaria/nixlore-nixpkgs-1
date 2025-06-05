From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixed quoting issue
Date: Thu, 05 Jun 2025 10:08:55 +0000
Message-ID: <414188.patch.cd40c018d768@nixpkgs.nixlore.dev>
In-Reply-To: <414188@nixpkgs.nixlore.dev>
References: <414188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414188/commits/cd40c018d768c44f8995f8aa7c1fef662158c991
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mailspring.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
index d2217a4d5dfa..066f215ba99c 100644
--- a/nixos/modules/programs/mailspring.nix
+++ b/nixos/modules/programs/mailspring.nix
@@ -29,7 +29,7 @@ let
       version = lib.getVersion pkgs.mailspring;
       executable = pkgs.writeShellScript "mailspring.sh" ''
         EXECUTABLE=${lib.getExe pkgs.mailspring}
-        FLAGS=${
+        FLAGS='${
           lib.concatStringsSep " " (
             [ ]
             ++ lib.optional (settings.password-store != null) "--password-store=${settings.password-store}"
@@ -41,7 +41,7 @@ let
             ++ lib.optional (settings.enable-features != null) "--enable-features=${settings.enable-features}"
             ++ lib.optional (settings.ozone-platform != null) "--ozone-platform=${settings.ozone-platform}"
           )
-        }
+        }'
 
         if [ "$#" -gt 0 ]; then
           $EXECUTABLE "$@"
