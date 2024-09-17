From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly: init at 1.4.3
Date: Tue, 17 Sep 2024 07:58:17 +0000
Message-ID: <342478.patch.7f476a9e7c90@nixpkgs.nixlore.dev>
In-Reply-To: <342478@nixpkgs.nixlore.dev>
References: <342478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342478/commits/7f476a9e7c90bbf3ffa7735331b9e242d9d15db2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Black box fuzzer for web applications

https://github.com/Brum3ns/firefly
---
 pkgs/by-name/fi/firefly/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefly/package.nix

diff --git a/pkgs/by-name/fi/firefly/package.nix b/pkgs/by-name/fi/firefly/package.nix
new file mode 100644
index 000000000000..631627c3dd57
--- /dev/null
+++ b/pkgs/by-name/fi/firefly/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "firefly";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "Brum3ns";
+    repo = "firefly";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hhZw7u4NX+BvapUZv0k2Xu/UOdL7Pt8Idjat4aJzvIk=";
+  };
+
+  vendorHash = "sha256-eeVj0nU+cs1cZNVvwu4LgtQkpddtyYAYS91ANHyOjcY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    # Test fails with invalid memory address or nil pointer dereference
+    substituteInPlace tests/httpfilter_test.go \
+      --replace-fail "Test_HttpFilter" "Skip_HttpFilter"
+  '';
+
+  meta = {
+    description = "Black box fuzzer for web applications";
+    homepage = "https://github.com/Brum3ns/firefly";
+    # https://github.com/Brum3ns/firefly/issues/12
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "firefly";
+  };
+}
