From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.liquidtux: 0.1.0-unstable-2021-12-16 -> 0.1.0-unstable-2025-01-16
Date: Tue, 11 Mar 2025 11:28:01 +0000
Message-ID: <388957.patch.fefafa51ca83@nixpkgs.nixlore.dev>
In-Reply-To: <388957@nixpkgs.nixlore.dev>
References: <388957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388957/commits/fefafa51ca83623783d4a07a27a1a7b5caa35ed3
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/liquidtux/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/liquidtux/default.nix b/pkgs/os-specific/linux/liquidtux/default.nix
index a5a2387d6374..dde260e718af 100644
--- a/pkgs/os-specific/linux/liquidtux/default.nix
+++ b/pkgs/os-specific/linux/liquidtux/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   name = "liquidtux-${version}-${kernel.version}";
-  version = "unstable-2021-12-16";
+  version = "0.1.0-unstable-2025-01-16";
 
   src = fetchFromGitHub {
     owner = "liquidctl";
     repo = "liquidtux";
-    rev = "342defc0e22ea58f8ab2ab0f191ad3fd302c44cb";
-    sha256 = "12rc3vzfq8vnq9x9ca6swk5ag0xkpgkzmga8ga7q80mah9kxbaax";
+    rev = "4613127ac6a7f1f0a98009045ea8c16f6b960533";
+    sha256 = "sha256-68W7n3QWoAO07FDW45ualpOo5Cty6vcQt/9cLtlnDX0=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -25,7 +25,10 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+    cd drivers/hwmon
     install nzxt-grid3.ko nzxt-kraken2.ko nzxt-kraken3.ko nzxt-smart2.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon
+    runHook postInstall
   '';
 
   meta = with lib; {
