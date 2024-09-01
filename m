From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mapproxy: add geospatial team to maintainers
Date: Sun, 01 Sep 2024 04:45:30 +0000
Message-ID: <338741.patch.9762339aaab3@nixpkgs.nixlore.dev>
In-Reply-To: <338741@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741/commits/9762339aaab340e350527492929c65809a5a9232
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index ccd193453093..454e9329819a 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -32,10 +32,11 @@ buildPythonApplication rec {
   #    https://github.com/NixOS/nixpkgs/issues/33876
   #    https://github.com/NixOS/nixpkgs/pull/56480
   doCheck = false;
-  meta = with lib; {
+
+  meta = {
   description = "Open source proxy for geospatial data";
   homepage = "https://mapproxy.org/";
-  license = licenses.asl20;
-  maintainers = with maintainers; [ rakesh4g ];
+  license = lib.licenses.asl20;
+  maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ rakesh4g ]);
   };
 }
