From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] darwin.libutil: use bootstrap SDK
Date: Tue, 05 Nov 2024 17:16:38 +0000
Message-ID: <353873.patch.17cc7a6f1606@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873/commits/17cc7a6f16065d96d3352aea749154ee401b53e3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libutil/package.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libutil/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libutil/package.nix
index c783b1edfe56..95f35054e026 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libutil/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libutil/package.nix
@@ -21,7 +21,7 @@ mkAppleDerivation {
   ];
 
   buildInputs = [
-    apple-sdk_14
+    (apple-sdk_14.override { enableBootstrap = true; })
     copyfile
   ];
 
