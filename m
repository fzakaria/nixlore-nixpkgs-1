From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpupower-gui: fix crash when freq is set
Date: Sun, 25 Aug 2024 06:41:27 +0000
Message-ID: <337180.patch.fd7cfbba4849@nixpkgs.nixlore.dev>
In-Reply-To: <337180@nixpkgs.nixlore.dev>
References: <337180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337180/commits/fd7cfbba484950f9ad8bf854a028ca5e439fc72d
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cpupower-gui/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/cpupower-gui/default.nix b/pkgs/os-specific/linux/cpupower-gui/default.nix
index be11dff2bd35..ca6ce58bad45 100644
--- a/pkgs/os-specific/linux/cpupower-gui/default.nix
+++ b/pkgs/os-specific/linux/cpupower-gui/default.nix
@@ -42,6 +42,11 @@ buildPythonApplication rec {
       url = "https://github.com/vagnum08/cpupower-gui/commit/97f8ac02fe33e412b59d3f3968c16a217753e74b.patch";
       sha256 = "XYnpm03kq8JLMjAT73BMCJWlzz40IAuHESm715VV6G0=";
     })
+    # Fixes https://github.com/vagnum08/cpupower-gui/issues/86
+    (fetchpatch {
+      url = "https://github.com/vagnum08/cpupower-gui/commit/22ea668aa4ecf848149ea4c150aa840a25dc6ff8.patch";
+      sha256 = "sha256-Mri7Af1Y79lt2pvZl4DQSvrqSLIJLIjzyXwMPFEbGVI=";
+    })
   ];
 
   nativeBuildInputs = [
