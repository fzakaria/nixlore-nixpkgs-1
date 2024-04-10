From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: 2.19.3 -> 2.19.4
Date: Wed, 10 Apr 2024 10:53:50 +0000
Message-ID: <302530.c2047207091@nixpkgs.nixlore.dev>
In-Reply-To: <302530@nixpkgs.nixlore.dev>
References: <302530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302530#issuecomment-2047207091
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an M1 macbook air (ignore the silly hostname):
```
linus@windows7 master % git show
commit 59ef524f69962e5b5de5b767aadb9af325dd7f65 (HEAD)
Author: Markus Theil <theil.markus@gmail.com>
Date:   Sun Mar 24 16:37:50 2024 +0100

    botan2: 2.19.3 -> 2.19.4

    Full release notes: https://botan.randombit.net/news.html#version-2-19-4-2024-02-20

    Selected items:
    * Fix DoS with arbitrary length primes of ECC curves
    * Switch to constant time GCD
    * Fix for NIST KeyWrap
    * Add support for short nonces with AES-XTS

    Signed-off-by: Markus Theil <theil.markus@gmail.com>

diff --git a/pkgs/development/libraries/botan/2.0.nix b/pkgs/development/libraries/botan/2.0.nix
index 53b4e167a7d9..c9a45218dfb4 100644
--- a/pkgs/development/libraries/botan/2.0.nix
+++ b/pkgs/development/libraries/botan/2.0.nix
@@ -2,6 +2,6 @@

 callPackage ./generic.nix (args // {
   baseVersion = "2.19";
-  revision = "3";
-  hash = "sha256-2uBH85nFpH8IfbXT2dno8RrkmF0UySjXHaGv+AGALVU=";
+  revision = "4";
+  hash = "sha256-WjqI72Qz6XvKsO+h7WDGGX5K2p2dMLwcR0N7+JuX8nY=";
 })
linus@windows7 master % nix-build -A monotone
/nix/store/gn16vxq006mbgbh3n9pj7w1ln8w3a8nv-monotone-1.1-unstable-2021-05-01
linus@windows7 master % nix eval -f . monotone.drvPath
"/nix/store/98sp6x3a70hd2znyi9yg11agw45cpkyy-monotone-1.1-unstable-2021-05-01.drv"
linus@windows7 master % nix --version
nix (Nix) 2.19.2
```
