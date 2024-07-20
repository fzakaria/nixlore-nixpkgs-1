From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: explicitly allow cuTENSOR, disallow generic unfreeRedistributable
Date: Sat, 20 Jul 2024 17:35:38 +0000
Message-ID: <328707.patch.e6e5ee6216d2@nixpkgs.nixlore.dev>
In-Reply-To: <328707@nixpkgs.nixlore.dev>
References: <328707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328707/commits/e6e5ee6216d2761c2ad2146287c91b83b9430037
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 365e306455ac..49f288c2facf 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -19,10 +19,10 @@ let
     builtins.all (
       license:
       license.free
-      || license.redistributable
       || builtins.elem license.shortName [
         "CUDA EULA"
         "cuDNN EULA"
+        "cuTENSOR EULA"
         "NVidia OptiX EULA"
       ]
     ) (ensureList p.meta.license);
