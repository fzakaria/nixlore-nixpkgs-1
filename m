From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextjs-ollama-llm-ui: add env var control over cache dir
Date: Sat, 21 Dec 2024 01:31:25 +0000
Message-ID: <366977.patch.792c4b5677e8@nixpkgs.nixlore.dev>
In-Reply-To: <366977@nixpkgs.nixlore.dev>
References: <366977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366977/commits/792c4b5677e8ce0f3a2c15b778b5447c31012682
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
index 866f9b5babfe..b54d9c6a157b 100644
--- a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
+++ b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
@@ -66,6 +66,9 @@ buildNpmPackage {
 
     # https://github.com/vercel/next.js/discussions/58864
     ln -s /var/cache/nextjs-ollama-llm-ui $out/share/homepage/.next/cache
+    # also provide a environment variable to override the cache directory
+    substituteInPlace $out/share/homepage/node_modules/next/dist/server/image-optimizer.js \
+        --replace '_path.join)(distDir,' '_path.join)(process.env["NEXT_CACHE_DIR"] || distDir,'
 
     chmod +x $out/share/homepage/server.js
 
