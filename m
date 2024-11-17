From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: remove a step of the bootstrap process for some cross builds
Date: Sun, 17 Nov 2024 17:10:48 +0000
Message-ID: <356768.patch.77918b4c85ab@nixpkgs.nixlore.dev>
In-Reply-To: <356768@nixpkgs.nixlore.dev>
References: <356768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356768/commits/77918b4c85ab02e89bd32f873a745aacc83adcbd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove a requirement on an unnecessary derivation for more cases
than just fastCross.
---
 pkgs/development/compilers/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 788f8e67da08..0deee80afac8 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -56,7 +56,7 @@ in
       # Like `buildRustPackages`, but may also contain prebuilt binaries to
       # break cycle. Just like `bootstrapTools` for nixpkgs as a whole,
       # nothing in the final package set should refer to this.
-      bootstrapRustPackages = if fastCross
+      bootstrapRustPackages = if (fastCross || stdenv.buildPlatform != stdenv.hostPlatform)
       then pkgsBuildBuild.rustPackages
       else
         self.buildRustPackages.overrideScope (_: _:
