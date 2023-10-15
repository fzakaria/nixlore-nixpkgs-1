From: "test" <test@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Enable tests
Date: Sun, 15 Oct 2023 08:40:51 +0000
Message-ID: <261172.patch.f41c547759c9@nixpkgs.nixlore.dev>
In-Reply-To: <261172@nixpkgs.nixlore.dev>
References: <261172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261172/commits/f41c547759c9090524558b73547165f117d93799
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/radicle-cli/default.nix       | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
index 0c5c520de7fe..226ba2581e7e 100644
--- a/pkgs/applications/version-management/radicle-cli/default.nix
+++ b/pkgs/applications/version-management/radicle-cli/default.nix
@@ -10,6 +10,8 @@
 , openssl
 , libusb1
 , AppKit
+, git
+, openssh
 , testers
 , radicle-cli
 }:
@@ -58,7 +60,15 @@ rustPlatform.buildRustPackage {
   # however is doesn't seem possible
   # to pass "-E not ((package(radicle-cli) and binary(commands)) or (package(radicle-node)))"
   # to cargo nextest as shell quoting keeps breaking the argument being passed.
-  doCheck = false;
+  doCheck = true;
+
+  nativeCheckInputs = [
+    git
+    openssh
+  ];
+  preCheck = ''
+    eval $(ssh-agent)
+  '';
 
   passthru.tests = {
     version = testers.testVersion { package = radicle-cli; };
