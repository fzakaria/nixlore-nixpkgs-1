From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ollama: only need darwin frameworks from pkgsHostTarget
Date: Thu, 04 Jul 2024 20:21:25 +0000
Message-ID: <324659.patch.492144b8d424@nixpkgs.nixlore.dev>
In-Reply-To: <324659@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659/commits/492144b8d424c0452ba9e3b6abc5bcf25b1ab789
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 6f7b596e064b..adcbad2241e4 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -167,8 +167,7 @@ goBuild {
   ] ++ lib.optionals (enableRocm || enableCuda) [
     makeWrapper
     autoAddDriverRunpath
-  ] ++ lib.optionals stdenv.isDarwin
-    metalFrameworks;
+  ];
 
   buildInputs = lib.optionals enableRocm
     (rocmLibs ++ [ libdrm ])
