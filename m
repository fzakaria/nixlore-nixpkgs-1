From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: suppress Python warnings on `x86_64-darwin`
Date: Mon, 26 Aug 2024 03:50:03 +0000
Message-ID: <337386.patch.24536bf02cd9@nixpkgs.nixlore.dev>
In-Reply-To: <337386@nixpkgs.nixlore.dev>
References: <337386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337386/commits/24536bf02cd9b199fdca550ba7e4f53b9a94119a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 96c8d9f64551..07c945e2b230 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -270,6 +270,23 @@ let
     checkFlags = [
       # Do not create __pycache__ when running tests.
       "PYTHONDONTWRITEBYTECODE=1"
+    ] ++ lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
+      # Python 3.12 introduced a warning for calling `os.fork()` in a
+      # multi‐threaded program. For some reason, the Node.js
+      # `tools/pseudo-tty.py` program used for PTY‐related tests
+      # triggers this warning on Hydra, on `x86_64-darwin` only,
+      # despite not creating any threads itself. This causes the
+      # Node.js test runner to misinterpret the warnings as part of the
+      # test output and fail. It does not reproduce reliably off Hydra
+      # on Intel Macs, or occur on the `aarch64-darwin` builds.
+      #
+      # This seems likely to be related to Rosetta 2, but it could also
+      # be some strange x86‐64‐only threading behaviour of the Darwin
+      # system libraries, or a bug in CPython, or something else
+      # haunted about the Nixpkgs/Hydra build environment. We silence
+      # the warnings in the hope that closing our eyes will make the
+      # ghosts go away.
+      "PYTHONWARNINGS=ignore::DeprecationWarning"
     ] ++ lib.optionals (!stdenv.buildPlatform.isDarwin || lib.versionAtLeast version "20") [
       "FLAKY_TESTS=skip"
       # Skip some tests that are not passing in this context
