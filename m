From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edid-decode: enable parallel building
Date: Wed, 04 Sep 2024 13:03:53 +0000
Message-ID: <339538.patch.97bbc15dffa7@nixpkgs.nixlore.dev>
In-Reply-To: <339538@nixpkgs.nixlore.dev>
References: <339538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339538/commits/97bbc15dffa7352f2223f7305d7dd994de1e763f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j20.
---
 pkgs/tools/misc/edid-decode/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/edid-decode/default.nix b/pkgs/tools/misc/edid-decode/default.nix
index 24c4266424a7..fc3705bda095 100644
--- a/pkgs/tools/misc/edid-decode/default.nix
+++ b/pkgs/tools/misc/edid-decode/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
     export mandir=/share/man
   '';
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
