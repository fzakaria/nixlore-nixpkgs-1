From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsc: 2.8.7 -> 2.8.8
Date: Thu, 05 Sep 2024 02:06:10 +0000
Message-ID: <339686.patch.c585a85e49e4@nixpkgs.nixlore.dev>
In-Reply-To: <339686@nixpkgs.nixlore.dev>
References: <339686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339686/commits/c585a85e49e44f5d5d1dcb48752cc41916a36804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nsc/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/system/nsc/default.nix b/pkgs/tools/system/nsc/default.nix
index 4930484accb5..e4775e7ebb84 100644
--- a/pkgs/tools/system/nsc/default.nix
+++ b/pkgs/tools/system/nsc/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "nsc";
-  version = "2.8.7";
+  version = "2.8.8";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-uJR4AdXGSL3vKUABpBBteND7EUocKz+mLRqt5XPdREk=";
+    hash = "sha256-ZaizxiNGiyV3Z18U4W2LcqZXDLfUB7NhuURNVbx6M4s=";
   };
 
   ldflags = [
@@ -27,24 +27,26 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd nsc \
       --bash <($out/bin/nsc completion bash) \
       --fish <($out/bin/nsc completion fish) \
       --zsh <($out/bin/nsc completion zsh)
   '';
 
-  preCheck = ''
-    # Tests attempt to write to the home directory.
+  preInstall = ''
+    # asc attempt to write to the home directory.
     export HOME=$(mktemp -d)
   '';
 
+  preCheck = preInstall;
+
   # Tests currently fail on darwin because of a test in nsc which
   # expects command output to contain a specific path. However
   # the test strips table formatting from the command output in a naive way
   # that removes all the table characters, including '-'.
   # The nix build directory looks something like:
-  # /private/tmp/nix-build-nsc-2.8.7.drv-0/nsc_test2000598938/keys
+  # /private/tmp/nix-build-nsc-2.8.8.drv-0/nsc_test2000598938/keys
   # Then the `-` are removed from the path unintentionally and the test fails.
   # This should be fixed upstream to avoid mangling the path when
   # removing the table decorations from the command output.
