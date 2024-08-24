From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tkey-ssh-agent: add updateScript
Date: Sat, 24 Aug 2024 04:12:06 +0000
Message-ID: <336939.patch.cec81c6d5374@nixpkgs.nixlore.dev>
In-Reply-To: <336939@nixpkgs.nixlore.dev>
References: <336939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336939/commits/cec81c6d537490ecce379441a1a0ecd4879442ff
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 3a38389ae4a9..22084de6986b 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{ lib, fetchFromGitHub, buildGoModule, gitUpdater }:
 
 buildGoModule rec {
   pname = "tkey-ssh-agent";
@@ -17,6 +17,8 @@ buildGoModule rec {
     "cmd/tkey-ssh-agent"
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = with lib; {
     description = "SSH Agent for TKey, the flexible open hardware/software USB security key";
     homepage    = "https://tillitis.se/app/tkey-ssh-agent/";
