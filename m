From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python3Packages.twisted: disable test_cpuCount test
Date: Sat, 08 Feb 2025 00:50:54 +0000
Message-ID: <380245.patch.f3b3507c01e7@nixpkgs.nixlore.dev>
In-Reply-To: <380245@nixpkgs.nixlore.dev>
References: <380245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380245/commits/f3b3507c01e78e4a72117af864f43f39af7ea20c
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test checks for the number of availaible CPU cores using two
different methods, and asserts that they are equal. In situations such
as LXC containers that do not have all cores availaible, one method can
still return the real total CPU core count, and the other will return
the number enabled. This causes a needless build fail in LXC.
---
 pkgs/development/python-modules/twisted/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index e461ba2df163..199944707eb4 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -109,6 +109,10 @@ buildPythonPackage rec {
             "MulticastTests.test_multicast"
             "MulticastTests.test_multiListen"
           ];
+          "src/twisted/trial/test/test_script.py" = [
+            # Fails in LXC containers with less than all cores availaible (limits.cpu)
+            "AutoJobsTests.test_cpuCount"
+          ];
           "src/twisted/internet/test/test_unix.py" = [
             # flaky?
             "UNIXTestsBuilder.test_sendFileDescriptorTriggersPauseProducing"
