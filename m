From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rusty-psn-gui: add mainProgram
Date: Sun, 13 Apr 2025 01:06:09 +0000
Message-ID: <398255.patch.0aad9cdd465a@nixpkgs.nixlore.dev>
In-Reply-To: <398255@nixpkgs.nixlore.dev>
References: <398255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398255/commits/0aad9cdd465a6e9e55b489c3925df988fb5bf1d6
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-psn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index 8dffbc41719c..cdc0a2f7949c 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -96,6 +96,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ AngryAnt ];
-    mainProgram = "rusty-psn";
+    mainProgram = if withGui then "rusty-psn-gui" else "rusty-psn";
   };
 }
