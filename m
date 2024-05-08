From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] refactor: better use mkdir
Date: Wed, 08 May 2024 20:51:57 +0000
Message-ID: <310201.patch.249852871317@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/249852871317053d3964efafe13ca31f0fb979bf
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/tools/networking/zap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 91800bef516c..9c927644461b 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -62,7 +62,7 @@ let
     # Copying config and adding version tag before first use to avoid permission
     # issues if zap tries to copy config on it's own.
     installPhase = ''
-      mkdir -p "$out/bin" "$out/share"
+      mkdir -p $out/{bin,share}
       cp -pR . "$out/share/${pname}/"
 
       cat >> "$out/bin/${pname}" << EOF
