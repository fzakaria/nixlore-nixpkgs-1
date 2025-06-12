From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cc-wrapper.supported: fix eval
Date: Thu, 12 Jun 2025 19:51:37 +0000
Message-ID: <416235.patch.9a74dcd00de0@nixpkgs.nixlore.dev>
In-Reply-To: <416235@nixpkgs.nixlore.dev>
References: <416235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416235/commits/9a74dcd00de0059e1d416b01daff68099e257820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently throws:

```
error: gcc7Stdenv has been removed from Nixpkgs, as it is unmaintained
and obsolete
```
---
 pkgs/test/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index bad29c346140..fe6f9eb43852 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -40,6 +40,8 @@ with pkgs;
               (filter (n: n != "gccCrossLibcStdenv"))
               (filter (n: n != "gcc49Stdenv"))
               (filter (n: n != "gcc6Stdenv"))
+              (filter (n: n != "gcc7Stdenv"))
+              (filter (n: n != "gcc8Stdenv"))
             ]
             ++
               lib.optionals
