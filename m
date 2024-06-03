From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: set default lessopen preprocessor to null
Date: Mon, 03 Jun 2024 17:46:51 +0000
Message-ID: <316979.patch.54bb89c66f33@nixpkgs.nixlore.dev>
In-Reply-To: <316979@nixpkgs.nixlore.dev>
References: <316979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316979/commits/54bb89c66f33f07ea61cef92e82b005163f8f34e
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/less.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index 50ea1586f688..75c6316b4a90 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -92,8 +92,8 @@ in
 
       lessopen = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
-        default = "|${pkgs.lesspipe}/bin/lesspipe.sh %s";
-        defaultText = lib.literalExpression ''"|''${pkgs.lesspipe}/bin/lesspipe.sh %s"'';
+        default = null;
+        example = lib.literalExpression ''"|''${pkgs.lesspipe}/bin/lesspipe.sh %s"'';
         description = ''
           Before less opens a file, it first gives your input preprocessor a chance to modify the way the contents of the file are displayed.
         '';
