From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.vmware: workstation-17.6.1-unstable-2024-10-12 -> workstation-17.6.3
Date: Wed, 21 May 2025 13:29:40 +0000
Message-ID: <409421.patch.00e28f744dbf@nixpkgs.nixlore.dev>
In-Reply-To: <409421@nixpkgs.nixlore.dev>
References: <409421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409421/commits/00e28f744dbfba1ba5f1ace152a17b85418c2b8f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78678dc803275b190bf3e41ee6cccfe70e1a6814)
---
 pkgs/os-specific/linux/vmware/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 3a5362104566..27f61d56a4a9 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -9,15 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vmware-modules";
-  version = "workstation-17.6.1-unstable-2024-10-12-${kernel.version}";
+  version = "workstation-17.6.3-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "philipl";
     repo = "vmware-host-modules";
-    # Developer no longer provides tags for kernel compatibility fixes
-    # Commit hash for branch workstation-17.6.1 as of 2024-10-15
-    rev = "3a7595bddb2239c2149d7f730a4b57c8bb120d99";
-    hash = "sha256-YqRnym5bOZ2ApMegOAeiUNyhsEsF5g1TVALtkUz/v6E=";
+    tag = "w17.6.3";
+    hash = "sha256-n9aLpHcO7m51eRtcWWBfTpze0JIWvne+UcYACoA5afc=";
   };
 
   hardeningDisable = [ "pic" ];
