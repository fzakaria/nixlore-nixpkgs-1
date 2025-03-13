From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] akkoma: provide update script
Date: Thu, 13 Mar 2025 17:18:38 +0000
Message-ID: <389560.patch.166734e3061d@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/166734e3061d89d6c9efce5988d0be1c9f651400
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0517cfb3a25a96ab84489317c399826e4eacad35)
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
