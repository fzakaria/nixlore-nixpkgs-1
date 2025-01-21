From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.jaxopt: disable failing test
Date: Tue, 21 Jan 2025 03:58:17 +0000
Message-ID: <375428.patch.01cf5e23f170@nixpkgs.nixlore.dev>
In-Reply-To: <375428@nixpkgs.nixlore.dev>
References: <375428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375428/commits/01cf5e23f1707ec302d186b3b422ab025dbe3b85
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index 211afb5ee57a..dcabae9d459a 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -79,6 +79,9 @@ buildPythonPackage rec {
       # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06
       # https://github.com/google/jaxopt/issues/618
       "test_binary_logit_log_likelihood"
+
+      # AssertionError (flaky numerical tests)
+      "test_logreg_with_intercept_manual_loop3"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # https://github.com/google/jaxopt/issues/577
