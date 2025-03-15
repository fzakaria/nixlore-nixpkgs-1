From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] default-crate-overrides: proc-macro-crate: don't break potential patches
Date: Sat, 15 Mar 2025 21:12:22 +0000
Message-ID: <390222.patch.606602b3282a@nixpkgs.nixlore.dev>
In-Reply-To: <390222@nixpkgs.nixlore.dev>
References: <390222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390222/commits/606602b3282a1152e1f0448055e3da50ced01e12
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b72d5e3341545483dfeb7a47d793820925b14bb0)
(cherry picked from commit 6537f876c0ec13fe9545047501f9990b0dea4583)
---
 pkgs/build-support/rust/default-crate-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 407f7e652c38..05fb879c4e0f 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -361,7 +361,7 @@ in
   # Assumes it can run Command::new(env::var("CARGO")).arg("locate-project")
   # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L244
   proc-macro-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
-    prePatch = (attrs.prePatch or "") + ''
+    postPatch = (attrs.postPatch or "") + ''
       substituteInPlace \
         src/lib.rs \
         --replace-fail \
