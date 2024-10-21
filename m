From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: fix metal support
Date: Mon, 21 Oct 2024 19:07:35 +0000
Message-ID: <350307.patch.66d16f804fa8@nixpkgs.nixlore.dev>
In-Reply-To: <350307@nixpkgs.nixlore.dev>
References: <350307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350307/commits/66d16f804fa84885ab3e7de51ec512e9a4639dd5
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 5d9e6f1b2125..df10f0a4fd81 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -141,6 +141,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cp *.so "$out/bin"
     cp *.embd "$out/bin"
 
+    ${lib.optionalString metalSupport ''
+      cp *.metal "$out/bin"
+    ''}
+
     ${lib.optionalString (!koboldLiteSupport) ''
       rm "$out/bin/kcpp_docs.embd"
       rm "$out/bin/klite.embd"
