From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Wed, 02 Apr 2025 07:07:49 +0000
Message-ID: <395400.patch.42cd6e85f78b@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400/commits/42cd6e85f78b7cf1296de9c7916df972486cabac
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes downstream test failures.
---
 pkgs/development/python-modules/httpx/default.nix   | 4 ++++
 pkgs/development/python-modules/httpx/setup-hook.sh | 5 +++++
 2 files changed, 9 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx/setup-hook.sh

diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index 3d0041508d8f..e63970de3118 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -108,6 +108,10 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  # stdenv's fake SSL_CERT_FILE breaks default http transport constructor with:
+  # FileNotFoundError: [Errno 2] No such file or directory
+  setupHook = ./setup-hook.sh;
+
   meta = with lib; {
     changelog = "https://github.com/encode/httpx/blob/${src.rev}/CHANGELOG.md";
     description = "Next generation HTTP client";
diff --git a/pkgs/development/python-modules/httpx/setup-hook.sh b/pkgs/development/python-modules/httpx/setup-hook.sh
new file mode 100644
index 000000000000..7e9ced07b69c
--- /dev/null
+++ b/pkgs/development/python-modules/httpx/setup-hook.sh
@@ -0,0 +1,5 @@
+httpxSslCertFileUnset() {
+    unset SSL_CERT_FILE
+}
+
+postHooks+=(httpxSslCertFileUnset)
