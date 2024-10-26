From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.stdenv: avoid building a second Python just for locales
Date: Sat, 26 Oct 2024 18:30:05 +0000
Message-ID: <351501.patch.53765b0fb33d@nixpkgs.nixlore.dev>
In-Reply-To: <351501@nixpkgs.nixlore.dev>
References: <351501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351501/commits/53765b0fb33db341bd67a4d97a2fed3863457c80
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 5a3ef15e392d..3c3f378fe5f9 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1016,6 +1016,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                   # Build expand-response-params with last stage like below
                   inherit (prevStage) expand-response-params;
                 };
+                # Avoid rebuilding bmake (and Python) just for locales
+                locale = superDarwin.locale.override { inherit (prevStage) bmake; };
               }
             );
 
