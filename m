From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: proc-macro-crate: don't break potential patches
Date: Mon, 09 Sep 2024 14:50:53 +0000
Message-ID: <340790.patch.b72d5e334154@nixpkgs.nixlore.dev>
In-Reply-To: <340790@nixpkgs.nixlore.dev>
References: <340790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340790/commits/b72d5e3341545483dfeb7a47d793820925b14bb0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 126be2ad99eb..64a77dcbfb83 100644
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
