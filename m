From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Purge MathWorks service host
Date: Sun, 17 Nov 2024 23:12:04 +0000
Message-ID: <356831.patch.2d2b27bf9f76@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/2d2b27bf9f765e5496e47be84154b6457ced27b4
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/matlab/matlab.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/matlab/matlab.nix b/pkgs/applications/science/math/matlab/matlab.nix
index ed8d465543ca..b531d160bdb2 100644
--- a/pkgs/applications/science/math/matlab/matlab.nix
+++ b/pkgs/applications/science/math/matlab/matlab.nix
@@ -134,7 +134,8 @@ stdenvNoCC.mkDerivation (self: {
       mkdir -p $HOME/.matlab/licenses
 
       # For some reason, MATLAB often fails to start unless this directory is cleared.
-      rm -rf ~/.MathWorks/ServiceHost/
+      # https://www.mathworks.com/matlabcentral/answers/1815365-how-do-i-uninstall-and-reinstall-the-mathworks-service-host
+      rm -rf ~/.MathWorks/ServiceHost ~/.MATLABConnector
     '';
 
     extraBwrapArgs = [
