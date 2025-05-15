From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irccat: 0.4.8 -> 0.4.12
Date: Thu, 15 May 2025 13:42:37 +0000
Message-ID: <407358.patch.008c1f714b58@nixpkgs.nixlore.dev>
In-Reply-To: <407358@nixpkgs.nixlore.dev>
References: <407358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407358/commits/008c1f714b58d71a3ec4433265f54e8a07bc7f5d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irccat/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ir/irccat/package.nix b/pkgs/by-name/ir/irccat/package.nix
index e1851f473d18..9e9d3c845470 100644
--- a/pkgs/by-name/ir/irccat/package.nix
+++ b/pkgs/by-name/ir/irccat/package.nix
@@ -6,22 +6,23 @@
 
 buildGoModule rec {
   pname = "irccat";
-  version = "0.4.8";
+  version = "0.4.12";
 
   src = fetchFromGitHub {
     owner = "irccloud";
     repo = "irccat";
     rev = "v${version}";
-    hash = "sha256-fr5x1usviJPbc4t5SpIVgV9Q6071XG8eYtyeyraddts=";
+    hash = "sha256-W6Qj+zg6jC304bEIQeFB8unSFgjV60zXV+I8hpw3AFA=";
   };
 
-  vendorHash = "sha256-IRXyM000ZDiLPHX20lXlx00tkCzBe5PqvdgXAvm0EAw=";
+  vendorHash = "sha256-SUE868jVJywqE0A5yjMWohrMw58OUnxGGxvcR8UzPfE=";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/irccloud/irccat";
+    changelog = "https://github.com/irccloud/irccat/releases/tag/v${version}0.4.11";
     description = "Send events to IRC channels from scripts and other applications";
     mainProgram = "irccat";
-    maintainers = with maintainers; [ qyliss ];
-    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ qyliss ];
+    license = lib.licenses.gpl3Only;
   };
 }
