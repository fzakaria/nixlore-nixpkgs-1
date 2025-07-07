From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: move $out/lib/build used by phpize to dev output
Date: Mon, 07 Jul 2025 17:18:02 +0000
Message-ID: <423266.patch.50343562c84a@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266/commits/50343562c84a2ba00561f5b5a3161ebd16d5bed4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index bafb3dc90a5e..34ace067ea6c 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -332,11 +332,15 @@ let
           '';
 
           postFixup = ''
-            mkdir -p $dev/bin $dev/share/man/man1
+            mkdir -p $dev/bin $dev/lib $dev/share/man/man1
             mv $out/bin/phpize $out/bin/php-config $dev/bin/
+            mv $out/lib/build $dev/lib/
             mv $out/share/man/man1/phpize.1.gz \
                $out/share/man/man1/php-config.1.gz \
                $dev/share/man/man1/
+
+            substituteInPlace $dev/bin/phpize \
+              --replace-fail "$out/lib" "$dev/lib"
           '';
 
           src = if phpSrc == null then defaultPhpSrc else phpSrc;
