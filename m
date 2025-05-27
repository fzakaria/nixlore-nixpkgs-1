From: =?utf-8?q?Marcel_M=C3=BCller?= <neikos@neikos.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: Use nixfmt-rfc-style from buildPackages set
Date: Tue, 27 May 2025 18:06:26 +0000
Message-ID: <411477.patch.842fa7428c9f@nixpkgs.nixlore.dev>
In-Reply-To: <411477@nixpkgs.nixlore.dev>
References: <411477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411477/commits/842fa7428c9f8475a1972c92abf12370e3ca6eb1
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs` might not contain the correct derivations if cross-compiling.
Using `buildPackages` ensures that the executables come from the correct
set.

Signed-off-by: Marcel Müller <neikos@neikos.email>
---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fe2e42855e0e..95bb2d6ea3c4 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -909,7 +909,7 @@ rec {
         nativeBuildInputs = [
           buildPackages.perl
           buildPackages.dpkg
-          pkgs.nixfmt-rfc-style
+          buildPackages.nixfmt-rfc-style
         ];
       }
       ''
