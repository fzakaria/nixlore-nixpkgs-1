From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] raspa-data: remove gzip
Date: Mon, 27 May 2024 22:57:13 +0000
Message-ID: <315204.patch.ad291eff6e72@nixpkgs.nixlore.dev>
In-Reply-To: <315204@nixpkgs.nixlore.dev>
References: <315204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315204/commits/ad291eff6e725ab8ef4dc1fd64939df239328052
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `nativeBuildInputs` had a typo anyway, so it was not in use
---
 pkgs/applications/science/molecular-dynamics/raspa/data.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/raspa/data.nix b/pkgs/applications/science/molecular-dynamics/raspa/data.nix
index bcc9dc3b372e..3361393eef15 100644
--- a/pkgs/applications/science/molecular-dynamics/raspa/data.nix
+++ b/pkgs/applications/science/molecular-dynamics/raspa/data.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenvNoCC
-, gzip
 , raspa
 }:
 
@@ -10,8 +9,6 @@ stdenvNoCC.mkDerivation rec {
 
   outputs = [ "out" "doc" ];
 
-  nativeBuildInpuhs = [ gzip ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/share/raspa"
