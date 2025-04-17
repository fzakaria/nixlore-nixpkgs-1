From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.dm-haiku: adapt to jax 0.6.0 API changes
Date: Thu, 17 Apr 2025 07:37:49 +0000
Message-ID: <399406.patch.b4ec483f5b7b@nixpkgs.nixlore.dev>
In-Reply-To: <399406@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406/commits/b4ec483f5b7b9730d25b5ce081d99d299ee6a2ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.jax.dev/en/latest/jax.extend.html
https://github.com/google-deepmind/dm-haiku/commit/cfe8480d253a93100bf5e2d24c40435a95399c96
---
 pkgs/development/python-modules/dm-haiku/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index 5ea929f8570e..0a818b0b8f36 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -58,6 +58,17 @@ let
       })
     ];
 
+    # AttributeError: jax.core.Var was removed in JAX v0.6.0. Use jax.extend.core.Var instead, and
+    # see https://docs.jax.dev/en/latest/jax.extend.html for details.
+    # Alrady on master: https://github.com/google-deepmind/dm-haiku/commit/cfe8480d253a93100bf5e2d24c40435a95399c96
+    # TODO: remove at the next release
+    postPatch = ''
+      substituteInPlace haiku/_src/jaxpr_info.py \
+        --replace-fail "jax.core.JaxprEqn" "jax.extend.core.JaxprEqn" \
+        --replace-fail "jax.core.Var" "jax.extend.core.Var" \
+        --replace-fail "jax.core.Jaxpr" "jax.extend.core.Jaxpr"
+    '';
+
     build-system = [ setuptools ];
 
     dependencies = [
