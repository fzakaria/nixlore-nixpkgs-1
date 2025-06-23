From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.scipy: 1.15.3 -> 1.16.0
Date: Mon, 23 Jun 2025 11:40:33 +0000
Message-ID: <419235.patch.5ae70921da48@nixpkgs.nixlore.dev>
In-Reply-To: <419235@nixpkgs.nixlore.dev>
References: <419235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419235/commits/5ae70921da48705eb72bc6bdb36fe2df77feaaac
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipy/scipy/compare/refs/tags/v1.15.3...refs/tags/v1.16.0

Changelog: https://github.com/scipy/scipy/releases/tag/v1.16.0
---
 pkgs/development/python-modules/scipy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index f6eccfe6da32..ddf61714f1e3 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -48,8 +48,8 @@ let
   #     nix-shell maintainers/scripts/update.nix --argstr package python3.pkgs.scipy
   #
   # The update script uses sed regexes to replace them with the updated hashes.
-  version = "1.15.3";
-  srcHash = "sha256-97z5CLRq/2kWjL2+ewHRA71vSfvCLHVJdOUZfDFnyhM=";
+  version = "1.16.0";
+  srcHash = "sha256-PFWUq7RsqMgBK1bTw52y1renoPygWNreikNTFHWE2Ig=";
   datasetsHashes = {
     ascent = "1qjp35ncrniq9rhzb14icwwykqg2208hcssznn3hz27w39615kh3";
     ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
@@ -104,7 +104,7 @@ buildPythonPackage {
   # that override globally the `numpy` attribute to point to `numpy_1`.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "numpy>=2.0.0,<2.5" numpy
+      --replace-fail "numpy>=2.0.0,<2.6" numpy
   '';
 
   build-system =
@@ -119,7 +119,7 @@ buildPythonPackage {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Minimal version required according to:
-      # https://github.com/scipy/scipy/blob/v1.14.0/scipy/meson.build#L185-L188
+      # https://github.com/scipy/scipy/blob/v1.16.0/scipy/meson.build#L238-L244
       (xcbuild.override {
         sdkVer = "13.3";
       })
