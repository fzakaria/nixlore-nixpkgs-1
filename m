From: "Robert Kovacsics" <robert.kovacsics@carallon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: Fix check failure of clamscan no tests
Date: Fri, 12 Jul 2024 11:03:39 +0000
Message-ID: <326533.patch.9485537de608@nixpkgs.nixlore.dev>
In-Reply-To: <326533@nixpkgs.nixlore.dev>
References: <326533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326533/commits/9485537de608224d1751ebcbf88ac55e56bf24fd
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like clamav uses `pytest` as a test runner preferentially, then
falls back to `unittest`. For some reason `unittest` isn't discovering
the tests inside clamav/unit_test/clamscan, and instead exitting with
`sys.exit(_NO_TESTS_EXITCODE)`.

I have checked actual `clamscan` tests are being run using
`nix develop .#clamscan`, `genericBuild`, `checkPhase` then manually
running `ctest -V`.

Fixes https://github.com/NixOS/nixpkgs/issues/325510
---
 pkgs/tools/security/clamav/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
index be40a271cc92..4f9ca4fe9e9f 100644
--- a/pkgs/tools/security/clamav/default.nix
+++ b/pkgs/tools/security/clamav/default.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  checkInputs = [
+    python3.pkgs.pytest
+  ];
+
   meta = with lib; {
     homepage = "https://www.clamav.net";
     description = "Antivirus engine designed for detecting Trojans, viruses, malware and other malicious threats";
