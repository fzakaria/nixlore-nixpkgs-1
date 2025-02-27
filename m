From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lego.tests: fix the eval
Date: Thu, 27 Feb 2025 22:21:49 +0000
Message-ID: <385653.patch.ae3b2edfefe5@nixpkgs.nixlore.dev>
In-Reply-To: <385653@nixpkgs.nixlore.dev>
References: <385653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385653/commits/ae3b2edfefe5964592f4e1dd4724aaf372063b60
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. lego.tests
    error:
       … while evaluating the attribute 'lego-dns'
         at pkgs/by-name/le/lego/package.nix:34:5:
           33|     lego-http = nixosTests.acme.http01-builtin;
           34|     lego-dns = nixosTests.acme.dns01-builtin;
             |     ^
           35|   };

       … while evaluating the attribute 'acme.dns01-builtin'
         at nixos/tests/all-tests.nix:149:3:
          148|   aaaaxy = runTest ./aaaaxy.nix;
          149|   acme = import ./acme/default.nix { inherit runTest; };
             |   ^
          150|   acme-dns = handleTest ./acme-dns.nix {};

       error: attribute 'dns01-builtin' missing
       at pkgs/by-name/le/lego/package.nix:34:16:
           33|     lego-http = nixosTests.acme.http01-builtin;
           34|     lego-dns = nixosTests.acme.dns01-builtin;
             |                ^
           35|   };
---
 pkgs/by-name/le/lego/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index da4f053d5221..113408fd109c 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -31,6 +31,6 @@ buildGoModule rec {
 
   passthru.tests = {
     lego-http = nixosTests.acme.http01-builtin;
-    lego-dns = nixosTests.acme.dns01-builtin;
+    lego-dns = nixosTests.acme.dns01;
   };
 }
