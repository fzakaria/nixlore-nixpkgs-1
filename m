From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] waagent: use buildPythonApplication
Date: Thu, 14 Dec 2023 13:13:04 +0000
Message-ID: <274220.patch.beff92b86faa@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220/commits/beff92b86faa946f1413e9fb419eacca51c76317
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/waagent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
index 38b7c8683e90..0310199e281a 100644
--- a/pkgs/applications/networking/cluster/waagent/default.nix
+++ b/pkgs/applications/networking/cluster/waagent/default.nix
@@ -20,7 +20,7 @@ let
   inherit (lib) makeBinPath;
 
 in
-python39.pkgs.buildPythonPackage rec {
+python39.pkgs.buildPythonApplication rec {
   pname = "waagent";
   version = "2.8.0.11";
   src = fetchFromGitHub {
