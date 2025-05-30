From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/74] ulog-cpp: run its real doctest-based test suite
Date: Fri, 30 May 2025 07:00:24 +0000
Message-ID: <412266.patch.b200783a3140@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/b200783a3140232bd73b628fee9ebb5f531f7340
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doctest was already load-bearing (find_package'd by test/CMakeLists.txt,
with ULOG_CPP_BUILD_TESTS defaulting on for a standalone build) - the
test binary was already being compiled every build, just never run.
Upstream's ctest wiring is broken (enable_testing()/add_test() only
called inside test/CMakeLists.txt, not the project root, so there's no
top-level CTestTestfile.cmake for ctest/make test to find - confirmed
empirically), so run the doctest binary directly instead. Moved
doctest to checkInputs since it's now only needed when doCheck is on.

6 test cases / 733 assertions pass.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ul/ulog-cpp/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ul/ulog-cpp/package.nix b/pkgs/by-name/ul/ulog-cpp/package.nix
index f9272da05570..8ecf4dadf47b 100644
--- a/pkgs/by-name/ul/ulog-cpp/package.nix
+++ b/pkgs/by-name/ul/ulog-cpp/package.nix
@@ -34,7 +34,24 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ doctest ];
+
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ULOG_CPP_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  checkInputs = [ doctest ];
+
+  # test/CMakeLists.txt calls enable_testing()/add_test() itself rather than
+  # at the project root, so the generated top-level CTestTestfile.cmake never
+  # aggregates it and `ctest`/`make test` finds "No tests were found!!!".
+  # Run the doctest binary directly instead.
+  checkPhase = ''
+    runHook preCheck
+    ./test/tests
+    runHook postCheck
+  '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
