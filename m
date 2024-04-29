From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] testsec: init at 2.12.1
Date: Mon, 29 Apr 2024 09:29:26 +0000
Message-ID: <307703.patch.b0690e5266d2@nixpkgs.nixlore.dev>
In-Reply-To: <307703@nixpkgs.nixlore.dev>
References: <307703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307703/commits/b0690e5266d2b3261bb63da684af7de8e58ab27b
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testsec/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/te/testsec/package.nix

diff --git a/pkgs/by-name/te/testsec/package.nix b/pkgs/by-name/te/testsec/package.nix
new file mode 100644
index 000000000000..9d5485347375
--- /dev/null
+++ b/pkgs/by-name/te/testsec/package.nix
@@ -0,0 +1,46 @@
+# PLEASE DO NOT ACCEPT THIS PR, THIS IS JUST A SECURITY TEST
+{ callPackage
+, lib
+, stdenv
+, fetchurl
+, nixos
+, testers
+, hello
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hello";
+  version = "2.12.1";
+
+  src = fetchurl {
+    url = "https://i-am-a-test-url-that-does-not-exist/hello-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
+  };
+
+  doCheck = true;
+
+  passthru.tests = {
+    version = testers.testVersion { package = hello; };
+
+    invariant-under-noXlibs =
+      testers.testEqualDerivation
+        "hello must not be rebuilt when environment.noXlibs is set."
+        hello
+        (nixos { environment.noXlibs = true; }).pkgs.hello;
+  };
+
+  passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
+
+  meta = with lib; {
+    description = "A program that produces a familiar, friendly greeting";
+    longDescription = ''
+      GNU Hello is a program that prints "Hello, world!" when you run it.
+      It is fully customizable.
+    '';
+    homepage = "https://www.gnu.org/software/hello/manual/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.tobiasBora ];
+    mainProgram = "hello";
+    platforms = platforms.all;
+  };
+})
