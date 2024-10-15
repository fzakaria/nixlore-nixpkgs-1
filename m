From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] azpainter: add darwin bundle
Date: Tue, 15 Oct 2024 09:35:48 +0000
Message-ID: <348744.patch.3d2d89f9ce7b@nixpkgs.nixlore.dev>
In-Reply-To: <348744@nixpkgs.nixlore.dev>
References: <348744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348744/commits/3d2d89f9ce7b6d064dc5b25da1e1df55ce8fb55c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azpainter/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 024a6a460832..dee38a7d7e8d 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   desktop-file-utils,
+  desktopToDarwinBundle,
   shared-mime-info,
   ninja,
   pkg-config,
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     shared-mime-info # for update-mime-info
     ninja
     pkg-config
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
     libX11
