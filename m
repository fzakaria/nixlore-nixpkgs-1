From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openra: disable parallel building
Date: Sat, 12 Oct 2024 11:11:41 +0000
Message-ID: <348077.patch.da2cfdb1aa3e@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077/commits/da2cfdb1aa3e0cbc004020a7fdf70372b3b9e563
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/build-engine.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index 31d0f84fce99..85644fadef06 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -35,6 +35,9 @@ buildDotnetModule rec {
 
   dontDotnetFixup = true;
 
+  # Microsoft.NET.Publish.targets(248,5): error MSB3021: Unable to copy file "[...]/Newtonsoft.Json.dll" to "[...]/Newtonsoft.Json.dll". Access to the path '[...]Newtonsoft.Json.dll' is denied. [/build/source/OpenRA.Mods.Cnc/OpenRA.Mods.Cnc.csproj]
+  enableParallelBuilding = false;
+
   preBuild = ''
     make VERSION=${engine.build}-${version} version
   '';
