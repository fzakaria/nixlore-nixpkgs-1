From: "Olivia Lee" <olivia@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glmark2: don't overwrite LD_LIBRARY_PATH from environment
Date: Tue, 22 Apr 2025 22:34:49 +0000
Message-ID: <400954.patch.2a8b17f1d5be@nixpkgs.nixlore.dev>
In-Reply-To: <400954@nixpkgs.nixlore.dev>
References: <400954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400954/commits/2a8b17f1d5bef1f03e4769cf2d6802261d1315c7
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For driver development, I usually point LD_LIBRARY_PATH at an
install-dir from an in-progress mesa checkout. Clearing the previous
LD_LIBRARY_PATH value breaks this, and causes glmark2 to attempt to use
the system drivers.
---
 pkgs/by-name/gl/glmark2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glmark2/package.nix b/pkgs/by-name/gl/glmark2/package.nix
index 1ba60f3588c4..9dffc8e1e928 100644
--- a/pkgs/by-name/gl/glmark2/package.nix
+++ b/pkgs/by-name/gl/glmark2/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     for binary in $out/bin/glmark2*; do
       wrapProgram $binary \
-        --set LD_LIBRARY_PATH ${libGL}/lib
+        --prefix LD_LIBRARY_PATH ":" ${libGL}/lib
     done
   '';
 
