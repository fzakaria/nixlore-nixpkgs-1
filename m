From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] nuget-to-nix: set SSL_CERT_FILE
Date: Fri, 23 Aug 2024 17:54:41 +0000
Message-ID: <336824.patch.60d3a7d2305b@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/60d3a7d2305b6f16f3d94ea71b9db51997849996
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for curl.
---
 pkgs/build-support/dotnet/nuget-to-nix/default.nix     | 3 ++-
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index c443e2ba6242..73f3995bb91d 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -9,12 +9,13 @@
 , curl
 , gnugrep
 , gawk
+, cacert
 }:
 
 runCommandLocal "nuget-to-nix" {
   script = substituteAll {
     src = ./nuget-to-nix.sh;
-    inherit runtimeShell;
+    inherit runtimeShell cacert;
 
     binPath = lib.makeBinPath [
       nix
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index aae56c8ddfb1..712f3e1a744c 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -3,6 +3,7 @@
 set -euo pipefail
 shopt -s nullglob
 
+export SSL_CERT_FILE=@cacert@/etc/ssl/certs/ca-bundle.crt
 export PATH="@binPath@:$PATH"
 # used for glob ordering of package names
 export LC_ALL=C
