From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: hack around aarch64-darwin build failure
Date: Tue, 11 Jun 2024 18:12:30 +0000
Message-ID: <319108.patch.5db38798a3a0@nixpkgs.nixlore.dev>
In-Reply-To: <319108@nixpkgs.nixlore.dev>
References: <319108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319108/commits/5db38798a3a0fb27aa37fd637c19f8e4a78389a9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 43a3c84f5e12..af5baf1bc3a5 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -272,6 +272,9 @@ self = stdenv.mkDerivation {
     (lib.mesonEnable "lmsensors" false)
     # Don’t build with glvnd support to make sure Mesa builds libGL on Darwin
     (lib.mesonEnable "glvnd" false)
+    # This gets enabled by mesonAutoFeatures and fails on aarch64-darwin,
+    # which makes no sense because Darwin has neither Intel nor RT, but OK
+    (lib.mesonEnable "intel-rt" false)
   ] ++ lib.optionals enableOpenCL [
     # Clover, old OpenCL frontend
     (lib.mesonOption "gallium-opencl" "icd")
