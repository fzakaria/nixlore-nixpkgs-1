From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lvm2: enable parallel building
Date: Wed, 07 May 2025 05:11:17 +0000
Message-ID: <404835.patch.794a6b6b3229@nixpkgs.nixlore.dev>
In-Reply-To: <404835@nixpkgs.nixlore.dev>
References: <404835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404835/commits/794a6b6b3229d6ff4162fab3a0af50d0f55116bb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 9da06cc09236..16282b3f33f0 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -141,6 +141,8 @@ stdenv.mkDerivation rec {
       "libdm.device-mapper"
     ];
 
+  enableParallelBuilding = true;
+
   # To prevent make install from failing.
   installFlags = [
     "OWNER="
