From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] fetchpijul: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:23 +0000
Message-ID: <300286.patch.f4781e98fb0c@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/f4781e98fb0c6c14c9fa64623abb2e5fe9efec19
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpijul/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
index fd41cfa55355..992f3009a03a 100644
--- a/pkgs/build-support/fetchpijul/default.nix
+++ b/pkgs/build-support/fetchpijul/default.nix
@@ -55,5 +55,7 @@ else
     inherit url change state channel;
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+    meta.repository = [ url ];
   }
 )
