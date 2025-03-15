From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] default-crate-overrides: proc-macro-crate: fix build for 3.3.0
Date: Sat, 15 Mar 2025 21:12:23 +0000
Message-ID: <390222.patch.dbb19a63f7e0@nixpkgs.nixlore.dev>
In-Reply-To: <390222@nixpkgs.nixlore.dev>
References: <390222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390222/commits/dbb19a63f7e0ad002ec30cd85a6578918e9a9775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bkchr/proc-macro-crate/commit/db99213ae08c7f6cd1dadda60c3b42d16f2c0099
(cherry picked from commit ef6e4ee7e57ac01ed509eb4ac3385683af716f81)
---
 pkgs/build-support/rust/default-crate-overrides.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 05fb879c4e0f..71cd4a3e8cb8 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -359,14 +359,14 @@ in
   };
 
   # Assumes it can run Command::new(env::var("CARGO")).arg("locate-project")
-  # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L244
+  # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L242
   proc-macro-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
     postPatch = (attrs.postPatch or "") + ''
       substituteInPlace \
         src/lib.rs \
         --replace-fail \
-        'env::var("CARGO").map_err(|_| Error::CargoEnvVariableNotSet)?' \
-        '"${lib.getBin buildPackages.cargo}/bin/cargo"'
+        'env::var("CARGO")' \
+        'Ok::<_, core::convert::Infallible>("${lib.getBin buildPackages.cargo}/bin/cargo")'
     '';
   };
 }
