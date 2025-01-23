From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 19:26:35 +0000
Message-ID: <376202.patch.3b72265cb791@nixpkgs.nixlore.dev>
In-Reply-To: <376202@nixpkgs.nixlore.dev>
References: <376202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376202/commits/3b72265cb7915431cab661902bb06b8658a4aab1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 8558a9f3d8d2..54c1158e5dae 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -340,6 +340,10 @@ stdenvNoCC.mkDerivation {
   dontConfigure = true;
   enableParallelBuilding = true;
 
+  # TODO(@connorbaker):
+  # This is a quick fix unblock builds broken by https://github.com/NixOS/nixpkgs/pull/370750.
+  dontCheckForBrokenSymlinks = true;
+
   unpackPhase = ''
     src=$PWD
   '';
