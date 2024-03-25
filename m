From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] libfprint: use runPhase to run a phase manually
Date: Mon, 25 Mar 2024 23:26:36 +0000
Message-ID: <299045.patch.fd2fc1fee3ef@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/fd2fc1fee3ef73c30be89b450240bdeb38bc86dc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use runPhase to run ninjaCheckPhase so that it runs no matter if
ninjaCheckPhase is a Bash function or a regular Bash variable.

Supress ninjaCheckPhase's preCheck and postCheck when called inside
installCheckPhase.
---
 pkgs/development/libraries/libfprint/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
index 41eef399162a..10cd79c64664 100644
--- a/pkgs/development/libraries/libfprint/default.nix
+++ b/pkgs/development/libraries/libfprint/default.nix
@@ -78,7 +78,9 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    ninjaCheckPhase
+    installCheckPhase=ninjaCheckPhase \
+      preCheck="" postCheck="" \
+      runPhase installCheckPhase
 
     runHook postInstallCheck
   '';
