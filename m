From: "Kovacsics Robert" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: Pass arguments to Java jar
Date: Wed, 04 Dec 2024 12:33:11 +0000
Message-ID: <361745.patch.a6225bbc173a@nixpkgs.nixlore.dev>
In-Reply-To: <361745@nixpkgs.nixlore.dev>
References: <361745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361745/commits/a6225bbc173ace9179b7afbac20e03c51e1282a6
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for opening files from the command line, giving other
arguments (e.g. `-q`) to run scripts.
---
 pkgs/by-name/st/stm32cubemx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index 5bca483b1af1..6b63680c2e3b 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -45,7 +45,7 @@ let
 
       cat << EOF > $out/bin/${pname}
       #!${stdenvNoCC.shell}
-      ${jdk17}/bin/java -jar $out/opt/STM32CubeMX/STM32CubeMX
+      ${jdk17}/bin/java -jar $out/opt/STM32CubeMX/STM32CubeMX "\$@"
       EOF
       chmod +x $out/bin/${pname}
 
