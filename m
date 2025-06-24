From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundlerApp: compress man pages
Date: Tue, 24 Jun 2025 09:51:46 +0000
Message-ID: <419503.patch.a7275f393ec3@nixpkgs.nixlore.dev>
In-Reply-To: <419503@nixpkgs.nixlore.dev>
References: <419503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419503/commits/a7275f393ec389e900d7b39093929fe70dedac6b
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-app/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index 0a0b5818f375..e23c6d0a3234 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -100,5 +100,6 @@ runCommand basicEnv.name cmdArgs ''
         lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"
       }gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
     done
+    compressManPages "''${!outputMan}"
   ''}
 ''
