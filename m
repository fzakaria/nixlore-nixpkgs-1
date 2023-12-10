From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php81Extensions.opcache: fix compile on zts build
Date: Sun, 10 Dec 2023 16:20:36 +0000
Message-ID: <273378.patch.7e25c398095f@nixpkgs.nixlore.dev>
In-Reply-To: <273378@nixpkgs.nixlore.dev>
References: <273378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273378/commits/7e25c398095f7d620bdf64b65d4492bc248b5005
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 08e863c38552..1abe3e7862f9 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -478,6 +478,7 @@ lib.makeScope pkgs.newScope (self: with self; {
             lib.optional
               (!stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind)
               valgrind.dev;
+          configureFlags = lib.optional php.ztsSupport "--disable-opcache-jit";
           zendExtension = true;
           postPatch = lib.optionalString stdenv.isDarwin ''
             # Tests are flaky on darwin
