From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] nixosTests.early-mount-options: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:15 +0000
Message-ID: <414711.patch.5df085c57ac0@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/5df085c57ac03d8f23aed492b1ee80a8ef24d007
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           | 2 +-
 nixos/tests/early-mount-options.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index afcd460418d4..53b5af5bd38a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -435,7 +435,7 @@ in
   dublin-traceroute = runTest ./dublin-traceroute.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
   earlyoom = runTestOn [ "x86_64-linux" ] ./earlyoom.nix;
-  early-mount-options = handleTest ./early-mount-options.nix { };
+  early-mount-options = runTest ./early-mount-options.nix;
   ec2-config = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-config or { };
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
   echoip = runTest ./echoip.nix;
diff --git a/nixos/tests/early-mount-options.nix b/nixos/tests/early-mount-options.nix
index 6d73a473e3b3..5a54c2f38907 100644
--- a/nixos/tests/early-mount-options.nix
+++ b/nixos/tests/early-mount-options.nix
@@ -1,5 +1,5 @@
 # Test for https://github.com/NixOS/nixpkgs/pull/193469
-import ./make-test-python.nix {
+{
   name = "early-mount-options";
 
   nodes.machine = {
