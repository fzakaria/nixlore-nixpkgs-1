From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.paperless: Test tesseract compiles when english is not staged
Date: Fri, 19 Apr 2024 08:50:20 +0000
Message-ID: <305267.patch.7067c4b0bb92@nixpkgs.nixlore.dev>
In-Reply-To: <305267@nixpkgs.nixlore.dev>
References: <305267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305267/commits/7067c4b0bb925263b848a895fcca03e4934d438f
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests for the regression introduced in #303388 and fixed in
f0721f377955.
---
 nixos/tests/paperless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index 3d834b29958d..3ef291ba7e06 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -23,6 +23,7 @@ import ./make-test-python.nix ({ lib, ... }: {
       };
       services.paperless.settings = {
         PAPERLESS_DBHOST = "/run/postgresql";
+        PAPERLESS_OCR_LANGUAGE = "deu";
       };
     };
   }; in self;
