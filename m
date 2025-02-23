From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioccheck: fix tweepy override
Date: Sun, 23 Feb 2025 02:35:21 +0000
Message-ID: <384408.patch.355a1dee213a@nixpkgs.nixlore.dev>
In-Reply-To: <384408@nixpkgs.nixlore.dev>
References: <384408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384408/commits/355a1dee213a14f79ec405de8ce2db6d31b8d051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioccheck/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/io/ioccheck/package.nix b/pkgs/by-name/io/ioccheck/package.nix
index 220710d01559..89b478f02347 100644
--- a/pkgs/by-name/io/ioccheck/package.nix
+++ b/pkgs/by-name/io/ioccheck/package.nix
@@ -31,6 +31,14 @@ let
           hash = "sha256-3BbQeCaAhlz9h5GnhficNubJHu4kTpnCDM4oKzlti0w=";
         };
         doCheck = false;
+        dependencies =
+          with self;
+          [
+            requests
+            requests-oauthlib
+            six
+          ]
+          ++ requests.optional-dependencies.socks;
       };
     };
   };
