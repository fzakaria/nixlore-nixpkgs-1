From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] akkoma: provide update script
Date: Thu, 13 Mar 2025 03:18:53 +0000
Message-ID: <389421.patch.20bd998a645f@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/20bd998a645fecdc5df4518772318bcbfb0c63e2
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index 706af29f418f..d88de213d70c 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -6,6 +6,7 @@
 , cmake
 , file
 , nixosTests
+, nix-update-script
 , ...
 }:
 beamPackages.mixRelease rec {
@@ -203,6 +204,8 @@ beamPackages.mixRelease rec {
     # Used to make sure the service uses the same version of elixir as
     # the package
     elixirPackage = beamPackages.elixir;
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
