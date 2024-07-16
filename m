From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.pdo_odbc: add `unixODBC` buildInput
Date: Tue, 16 Jul 2024 18:15:35 +0000
Message-ID: <327711.patch.5a8fa32afff5@nixpkgs.nixlore.dev>
In-Reply-To: <327711@nixpkgs.nixlore.dev>
References: <327711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327711/commits/5a8fa32afff53eb9ba049b5a828d130a02fd8120
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this commit, the `buildInputs` is required now:
https://github.com/php/php-src/commit/6635948b7ab709a488fc686dabd160b617ed7984

(cherry picked from commit 5073ae476cb9c95234075ce7709a78029437ba81)
---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 7377f60da7d3..23adb1c18dfe 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -548,6 +548,7 @@ in {
         {
           name = "pdo_odbc";
           internalDeps = [ php.extensions.pdo ];
+          buildInputs = [ unixODBC ];
           configureFlags = [ "--with-pdo-odbc=unixODBC,${unixODBC}" ];
           doCheck = false;
         }
