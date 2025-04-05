From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goarista: init at 0-unstable-2025-03-24
Date: Sat, 05 Apr 2025 21:11:37 +0000
Message-ID: <396427.patch.9e044e724d7b@nixpkgs.nixlore.dev>
In-Reply-To: <396427@nixpkgs.nixlore.dev>
References: <396427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396427/commits/9e044e724d7bc7a686077124619b39ebf843b077
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goarista/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/goarista/package.nix

diff --git a/pkgs/by-name/go/goarista/package.nix b/pkgs/by-name/go/goarista/package.nix
new file mode 100644
index 000000000000..87f68addd919
--- /dev/null
+++ b/pkgs/by-name/go/goarista/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "goarista";
+  version = "0-unstable-2025-03-24";
+
+  src = fetchFromGitHub {
+    owner = "aristanetworks";
+    repo = "goarista";
+    rev = "2af7f36a2220911d96d9d5cf8dee641a7c01eb07";
+    hash = "sha256-M/gZVn4ioaxRwbqlee3yeRfWIjaG6mFq2Z+XL5mGjoA=";
+  };
+
+  vendorHash = "sha256-5vdVHTQOXsYc8EdEGEAXk2ZX/6o88gHxBzfwETcwXvA=";
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestDeepSizeof"
+      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "TestDialTCPTimeoutWithTOS" ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Collection of open-source tools for network management and monitoring mostly based around gNMI";
+    homepage = "https://github.com/aristanetworks/goarista";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.haylin ];
+    mainProgram = "gnmi";
+  };
+}
