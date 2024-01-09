From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.paperless: Convert paperless extraConfig to settings
Date: Tue, 09 Jan 2024 11:35:59 +0000
Message-ID: <279806.patch.4500a82108c9@nixpkgs.nixlore.dev>
In-Reply-To: <279806@nixpkgs.nixlore.dev>
References: <279806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279806/commits/4500a82108c992ae69b7a0f6aa007d120adae5d7
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.paperless.extraConfig` has been replaced with
`services.paperless.settings` in #277019.
---
 nixos/tests/paperless.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index 6a51cc522bdc..3d834b29958d 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -21,7 +21,7 @@ import ./make-test-python.nix ({ lib, ... }: {
           }
         ];
       };
-      services.paperless.extraConfig = {
+      services.paperless.settings = {
         PAPERLESS_DBHOST = "/run/postgresql";
       };
     };
