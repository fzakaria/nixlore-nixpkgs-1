From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] writeShellApplication: add passthru argument
Date: Wed, 19 Jun 2024 08:57:04 +0000
Message-ID: <320973.patch.d04d2858c928@nixpkgs.nixlore.dev>
In-Reply-To: <320973@nixpkgs.nixlore.dev>
References: <320973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320973/commits/d04d2858c928ae57bec19d32b43ab5e3c91b9823
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 84b945d7647c..c5b27e85e5bb 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -222,6 +222,12 @@ rec {
          Type: AttrSet
        */
       meta ? { },
+      /*
+         `stdenv.mkDerivation`'s `passthru` argument.
+
+         Type: AttrSet
+       */
+      passthru ? { },
       /*
          The `checkPhase` to run. Defaults to `shellcheck` on supported
          platforms and `bash -n`.
@@ -265,7 +271,7 @@ rec {
       derivationArgs ? { },
     }:
     writeTextFile {
-      inherit name meta derivationArgs;
+      inherit name meta passthru derivationArgs;
       executable = true;
       destination = "/bin/${name}";
       allowSubstitutes = true;
