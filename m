From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: relax httpx and msgspec
Date: Wed, 05 Mar 2025 07:49:08 +0000
Message-ID: <387224.patch.d073485e69d1@nixpkgs.nixlore.dev>
In-Reply-To: <387224@nixpkgs.nixlore.dev>
References: <387224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387224/commits/d073485e69d13b93c92f6112c2b0a08f9ddac8a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallia/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index 7268e0475165..d54a87e02301 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -18,7 +18,11 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-izMTTZrp4aizq5jS51BNtq3lv9Kr+xI7scZfYKXA/oY=";
   };
 
-  pythonRelaxDeps = [ "aiofiles" ];
+  pythonRelaxDeps = [
+    "aiofiles"
+    "httpx"
+    "msgspec"
+  ];
 
   build-system = with python3.pkgs; [ poetry-core ];
 
