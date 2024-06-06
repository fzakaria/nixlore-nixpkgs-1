From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] grafana-alloy: fix build for darwin
Date: Thu, 06 Jun 2024 12:48:12 +0000
Message-ID: <317741.patch.0c88d126e7a7@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741/commits/0c88d126e7a7917e89a28279ae355fc92aec44d4
X-GitHub-Login: vunso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set proxyVendor = true, and re-enable lib.platforms.unix.
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 599fea48be0d..3e084896d164 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -23,7 +23,8 @@ buildGoModule rec {
     hash = "sha256-G+lLxdUnE07QXt2wBcS6K3DVHIS35aKCh0TZCzpNgBE=";
   };
 
-  vendorHash = "sha256-Dj3K0ynPPl350tNYClZDHNNan54N1iGfnryH60nO1bg=";
+  proxyVendor = true;
+  vendorHash = "sha256-eF2BvfxH7pKtBp/rTYxCxwSsuKRJlcBDkiJGPDsiNOE=";
 
   nativeBuildInputs = [ fixup-yarn-lock yarn nodejs ];
 
@@ -110,6 +111,6 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://grafana.com/oss/alloy";
     maintainers = with maintainers; [ flokli emilylange ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = lib.platforms.unix;
   };
 }
