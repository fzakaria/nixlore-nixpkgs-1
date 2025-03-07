From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2-proxy: fix tests on go 1.24, go back to go 1.24
Date: Fri, 07 Mar 2025 19:29:55 +0000
Message-ID: <387996.patch.9f156e0ec61a@nixpkgs.nixlore.dev>
In-Reply-To: <387996@nixpkgs.nixlore.dev>
References: <387996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387996/commits/9f156e0ec61a209ca8d18b7d23ec53b913107653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/fix-tests-go-1.24.diff | 13 +++++++++++++
 pkgs/by-name/oa/oauth2-proxy/package.nix            |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/oa/oauth2-proxy/fix-tests-go-1.24.diff

diff --git a/pkgs/by-name/oa/oauth2-proxy/fix-tests-go-1.24.diff b/pkgs/by-name/oa/oauth2-proxy/fix-tests-go-1.24.diff
new file mode 100644
index 000000000000..47162b625f41
--- /dev/null
+++ b/pkgs/by-name/oa/oauth2-proxy/fix-tests-go-1.24.diff
@@ -0,0 +1,13 @@
+diff --git a/pkg/apis/options/load_test.go b/pkg/apis/options/load_test.go
+index 32d52fb8..ef343fd1 100644
+--- a/pkg/apis/options/load_test.go
++++ b/pkg/apis/options/load_test.go
+@@ -470,7 +470,7 @@ func(in loadYAMLTableInput) {
+ 				configFile:     []byte(`stringSliceOption: "a"`),
+ 				input:          &TestOptions{},
+ 				expectedOutput: &TestOptions{},
+-				expectedErr:    errors.New("error unmarshalling config: error unmarshaling JSON: while decoding JSON: json: cannot unmarshal string into Go struct field TestOptions.StringSliceOption of type []string"),
++				expectedErr:    errors.New("error unmarshalling config: error unmarshaling JSON: while decoding JSON: json: cannot unmarshal string into Go struct field TestOptions.TestOptionSubStruct.StringSliceOption of type []string"),
+ 			}),
+ 			Entry("with a config file containing environment variable references", loadYAMLTableInput{
+ 				configFile: []byte("stringOption: ${TESTUSER}"),
diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index ac5162cea6b1..b463c5d0695b 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-# tests fail in a weird way on 1.24
-buildGo123Module rec {
+buildGoModule rec {
   pname = "oauth2-proxy";
   version = "7.8.1";
 
@@ -16,6 +15,10 @@ buildGo123Module rec {
     rev = "v${version}";
   };
 
+  patches = [
+    ./fix-tests-go-1.24.diff
+  ];
+
   vendorHash = "sha256-t/SJjh9bcsIevr3S0ysDlvtaIGzkks+qvfXF5/SEidE=";
 
   # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
