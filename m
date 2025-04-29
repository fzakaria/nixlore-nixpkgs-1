From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] spdk: fix build with dpdk 25.03
Date: Tue, 29 Apr 2025 09:55:08 +0000
Message-ID: <402786.patch.97c362cbfb00@nixpkgs.nixlore.dev>
In-Reply-To: <402786@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786/commits/97c362cbfb004289d4848ae7953ca1bad30bdabe
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/sp/spdk/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
index 7a3e57071253..58cd81ccdbce 100644
--- a/pkgs/by-name/sp/spdk/package.nix
+++ b/pkgs/by-name/sp/spdk/package.nix
@@ -69,6 +69,10 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs .
+
+    # can be removed again with next release, check is already in master
+    substituteInPlace module/scheduler/dpdk_governor/dpdk_governor.c \
+      --replace-fail "<rte_power.h>" " <rte_power_cpufreq.h>"
   '';
 
   enableParallelBuilding = true;
