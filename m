From: "Joel Andres Granados" <joel.granados@joelgranados.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update linux version in default.nix
Date: Sat, 09 Nov 2024 09:26:45 +0000
Message-ID: <354727.patch.71907ff4c25a@nixpkgs.nixlore.dev>
In-Reply-To: <354727@nixpkgs.nixlore.dev>
References: <354727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354727/commits/71907ff4c25ac10e7de6dcd22c7d967146a10f5d
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index b149b3f08d5c..40d8cff2dab5 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -111,12 +111,12 @@ let
 in {
   inherit makeLinuxHeaders;
 
-  linuxHeaders = let version = "6.10"; in
+  linuxHeaders = let version = "6.11"; in
     makeLinuxHeaders {
       inherit version;
       src = fetchurl {
         url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
-        hash = "sha256-d0aYQi7lTF8ecERW83xlwGtRtOmosIZvNFgNhv744iY=";
+        hash = "sha256-VdLGwCXrwngQx0jWYyXdW8YB6NMvhYHZ53ZzUpvayy4=";
       };
       patches = [
         ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
