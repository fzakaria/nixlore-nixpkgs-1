From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true
Date: Tue, 11 Mar 2025 07:43:47 +0000
Message-ID: <388908.patch.adad17e2d039@nixpkgs.nixlore.dev>
In-Reply-To: <388908@nixpkgs.nixlore.dev>
References: <388908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388908/commits/adad17e2d0398246717bcdd8a57d6f735fd3df2c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when __structuredAttrs is true, only the first element of
propagatedUserEnvPkgs was written to
$out/nix-support/propagated-user-env-packages.
---
 pkgs/stdenv/generic/builder.sh | 2 +-
 pkgs/stdenv/generic/setup.sh   | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 2d8d784982a8..991cb4379511 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -19,5 +19,5 @@ mkdir $out
 # in stdenv.
 mkdir $out/nix-support
 if [ "$propagatedUserEnvPkgs" ]; then
-    printf '%s ' $propagatedUserEnvPkgs > $out/nix-support/propagated-user-env-packages
+    printf '%s ' "${propagatedUserEnvPkgs[@]}" > $out/nix-support/propagated-user-env-packages
 fi
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 958fc54f277f..e37134e98ced 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1644,8 +1644,7 @@ fixupPhase() {
 
     if [ -n "${propagatedUserEnvPkgs:-}" ]; then
         mkdir -p "${!outputBin}/nix-support"
-        # shellcheck disable=SC2086
-        printWords $propagatedUserEnvPkgs > "${!outputBin}/nix-support/propagated-user-env-packages"
+        printWords "${propagatedUserEnvPkgs[@]}" > "${!outputBin}/nix-support/propagated-user-env-packages"
     fi
 
     runHook postFixup
