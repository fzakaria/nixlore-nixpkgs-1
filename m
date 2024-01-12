From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] man-pages: Install in parallel
Date: Fri, 12 Jan 2024 23:10:59 +0000
Message-ID: <280608.patch.11316c125ed8@nixpkgs.nixlore.dev>
In-Reply-To: <280608@nixpkgs.nixlore.dev>
References: <280608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280608/commits/11316c125ed8fe6b5acb4485704a1dd2e726c2ec
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine, reduces drv build time ~16s → ~10s.
---
 pkgs/data/documentation/man-pages/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
index 4613ea3f4dc5..7befda407d48 100644
--- a/pkgs/data/documentation/man-pages/default.nix
+++ b/pkgs/data/documentation/man-pages/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
   '';
   outputDocdev = "out";
 
+  enableParallelInstalling = true;
+
   meta = with lib; {
     description = "Linux development manual pages";
     homepage = "https://www.kernel.org/doc/man-pages/";
