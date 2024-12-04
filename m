From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-pecl: fix strictDeps
Date: Wed, 04 Dec 2024 19:43:52 +0000
Message-ID: <361855.patch.d7ba1edfb559@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855/commits/d7ba1edfb5598ad783b20bce23401f74b5a32af4
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phpize from the php package itself is needed in autoreconfPhase
---
 pkgs/build-support/php/build-pecl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index 16913a85c63d..79faa2c7700a 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation (
 
     inherit src;
 
+    strictDeps = true;
     nativeBuildInputs = [
+      php
       autoreconfHook
       re2c
     ] ++ nativeBuildInputs;
