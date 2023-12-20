From: "Colin Putney" <colin.putney@vannevarlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add relative path to test invocations, echo each evaluation for debugging
Date: Wed, 20 Dec 2023 18:34:43 +0000
Message-ID: <275701.patch.023164f7b168@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701/commits/023164f7b16867b7205a1f9a339d6e9bc903cc5d
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index aeafad99aa50..482105da9128 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -129,11 +129,18 @@ let
       chmod -R +w tests
       substituteAllInPlace tests/test_python.py
 
-      # run the tests by invoking the interpreter directly
-      ${attrs.interpreter} -m unittest discover --verbose tests | tee "$out/direct.txt"
+      # run the tests by invoking the interpreter via absolute path
+      echo "absolute path: ${attrs.interpreter}"
+      ${attrs.interpreter} -m unittest discover --verbose tests | tee "$out/absolute.txt"
+
+      # run the tests by invoking the interpreter via relative path
+      ln -s "${attrs.interpreter}" python
+      echo "relative path: ./python"
+      ./python -m unittest discover --verbose tests | tee "$out/relative.txt"
 
       # run the tests by invoking the interpreter via $PATH
       export PATH="$(dirname ${attrs.interpreter}):$PATH"
+      echo "PATH: $(basename ${attrs.interpreter})"
       "$(basename ${attrs.interpreter})" -m unittest discover --verbose tests | tee "$out/path.txt"
 
       # if we got this far, the tests passed
