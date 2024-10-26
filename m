From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodeinfo: strip and link static
Date: Sat, 26 Oct 2024 16:28:54 +0000
Message-ID: <351480.patch.7bbaef90300c@nixpkgs.nixlore.dev>
In-Reply-To: <351480@nixpkgs.nixlore.dev>
References: <351480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351480/commits/7bbaef90300c3ca7db01226fb40d65063e213cc8
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodeinfo/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
index 1667a2eb618c..76577fd154c9 100644
--- a/pkgs/by-name/no/nodeinfo/package.nix
+++ b/pkgs/by-name/no/nodeinfo/package.nix
@@ -16,9 +16,12 @@ buildGoModule rec {
     hash = "sha256-NNrMv4AS7ybuJfTgs+p61btSIxo+iMvzH7Y5ct46Dag=";
   };
 
+  modRoot = "./cli";
   tags = "extension";
-
-  sourceRoot = "${src.name}/cli";
+  ldflags = [
+    "-s"
+    "-w"
+  ];
 
   CGO_ENABLED = 0;
 
