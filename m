From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] fetchpijul: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:10 +0000
Message-ID: <330756.patch.34d54b2e1129@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/34d54b2e11291fe716a1f9d96e729fb415465336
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
