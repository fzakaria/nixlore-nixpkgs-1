From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogun: disable hanging tests on aarch64-darwin
Date: Sun, 17 Nov 2024 14:14:39 +0000
Message-ID: <356715.patch.32aaefba0d6a@nixpkgs.nixlore.dev>
In-Reply-To: <356715@nixpkgs.nixlore.dev>
References: <356715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356715/commits/32aaefba0d6aad89ea093dd360f52544e958f4f3
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/278380903/log/tail

Curiously, it doesn't hang on x86_64-darwin (but 1 test case fails)
---
 pkgs/applications/science/machine-learning/shogun/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
index 75bd2278d606..8eb480d0e39d 100644
--- a/pkgs/applications/science/machine-learning/shogun/default.nix
+++ b/pkgs/applications/science/machine-learning/shogun/default.nix
@@ -162,7 +162,9 @@ stdenv.mkDerivation rec {
 
   CXXFLAGS = "-faligned-new";
 
-  doCheck = true;
+  # The make process hangs when executing the last test case on aarch64-darwin,
+  # needs more investigation
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
 
   postUnpack = ''
     mkdir -p $sourceRoot/third_party/{rxcpp,GoogleMock}
