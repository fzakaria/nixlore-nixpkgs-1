From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] default-crate-overrides: proc-macro-crate: don't break potential patches
Date: Mon, 10 Mar 2025 23:19:53 +0000
Message-ID: <388844.patch.6537f876c0ec@nixpkgs.nixlore.dev>
In-Reply-To: <388844@nixpkgs.nixlore.dev>
References: <388844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388844/commits/6537f876c0ec13fe9545047501f9990b0dea4583
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b72d5e3341545483dfeb7a47d793820925b14bb0)
---
 pkgs/build-support/rust/default-crate-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 2d19f8828533..7903bc2dff0c 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -348,7 +348,7 @@
   # Assumes it can run Command::new(env::var("CARGO")).arg("locate-project")
   # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L244
   proc-macro-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
-    prePatch = (attrs.prePatch or "") + ''
+    postPatch = (attrs.postPatch or "") + ''
       substituteInPlace \
         src/lib.rs \
         --replace-fail \
