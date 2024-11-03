From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdm: relax hishel
Date: Sun, 03 Nov 2024 12:57:15 +0000
Message-ID: <353363.patch.9204a583f5d6@nixpkgs.nixlore.dev>
In-Reply-To: <353363@nixpkgs.nixlore.dev>
References: <353363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353363/commits/9204a583f5d6df2049b7243cf0ac7d4bfeb9af87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index a7b7f26f17a9..b8b43dc9f7f3 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -22,6 +22,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-xgwIPHlTtmgCNN4R6/BJsqmI9hbA0wFAiq4YCa+r/UM=";
   };
 
+  pythonRelaxDeps = [ "hishel" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = with python3.pkgs; [
