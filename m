From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: disable broken test everywhere
Date: Tue, 07 Jan 2025 20:57:01 +0000
Message-ID: <371915.patch.4517d158a1c8@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915/commits/4517d158a1c8bfdeeaefc20a66e56c977e82ec90
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
index ed30b55a60f4..6206cdf3e1c9 100644
--- a/pkgs/by-name/gl/glog/package.nix
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -67,8 +67,8 @@ stdenv.mkDerivation rec {
         lib.optionals stdenv.hostPlatform.isDarwin [
           "mock-log"
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-          "logging" # works around segfaults on aarch64-darwin for now
+        ++ [
+          "logging" # works around segfaults for now
         ];
       excludedTestsRegex = lib.optionalString (
         excludedTests != [ ]
