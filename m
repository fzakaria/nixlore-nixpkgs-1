From: "Mastermines1" <85805049+mastermines1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-cli-linux: 1.9.0 -> 1.9.1 Also changed fetchPypi to fetchFromGitHub
Date: Thu, 09 Jan 2025 15:45:59 +0000
Message-ID: <372411.patch.be7ebc6c8bba@nixpkgs.nixlore.dev>
In-Reply-To: <372411@nixpkgs.nixlore.dev>
References: <372411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372411/commits/be7ebc6c8bba22359adc95cb49f80d7bc8b730e3
X-GitHub-Login: mastermines1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli-linux/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-cli-linux/package.nix b/pkgs/by-name/sp/spotify-cli-linux/package.nix
index 9697bd5f6577..aa6351aac89d 100644
--- a/pkgs/by-name/sp/spotify-cli-linux/package.nix
+++ b/pkgs/by-name/sp/spotify-cli-linux/package.nix
@@ -1,12 +1,14 @@
-{ lib, python3Packages, fetchPypi, dbus }:
+{ lib, python3Packages, fetchFromGitHub, dbus }:
 python3Packages.buildPythonApplication rec {
   pname = "spotify-cli-linux";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YW9HLcy50d44TRUEEkWAd92Gr2sTpRiu/w/bhF+LdBM=";
+  src = fetchFromGitHub {
+    owner = "pwittchen";
+    repo = "spotify-cli-linux";
+    tag = "v${version}";
+    hash = "sha256-Ko/as7wiBHawmyag9jFZqpPUZhb3p1+oYcl+26XyBZk=";
   };
 
   preBuild = ''
