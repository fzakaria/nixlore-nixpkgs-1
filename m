From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avisynthplus: fix plugin loading
Date: Tue, 25 Mar 2025 19:23:43 +0000
Message-ID: <393175.patch.6c5bb26e424d@nixpkgs.nixlore.dev>
In-Reply-To: <393175@nixpkgs.nixlore.dev>
References: <393175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393175/commits/6c5bb26e424d542fbf5d8210987954de9934a828
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avisynthplus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
index 5c8c31bba877..1c5bee5f5557 100644
--- a/pkgs/by-name/av/avisynthplus/package.nix
+++ b/pkgs/by-name/av/avisynthplus/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-M+F7bUSlH6kAyQLCq0RxmaE19RqHPPleTMyRuz5zqPg=";
   };
 
+  patchPhase = ''
+    substituteInPlace ./avs_core/avisynth_conf.h.in \
+        --replace-fail '@CORE_PLUGIN_INSTALL_PATH@' '/run/current-system/sw/lib'
+  '';
+
   buildInputs = [
     libdevil
     soundtouch
