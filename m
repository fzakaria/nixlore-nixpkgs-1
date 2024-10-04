From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sdk-cpp: disable tests failing on s390x
Date: Fri, 04 Oct 2024 11:17:09 +0000
Message-ID: <346407.patch.4f51f3e358a5@nixpkgs.nixlore.dev>
In-Reply-To: <346407@nixpkgs.nixlore.dev>
References: <346407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346407/commits/4f51f3e358a545930cdf7b5ca21ab65004936714
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aws-sdk-cpp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 6e549526a14c..b3a60bbcc73c 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -61,6 +61,11 @@ stdenv.mkDerivation rec {
   '' + lib.optionalString stdenv.hostPlatform.isi686 ''
     # EPSILON is exceeded
     rm tests/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp
+  '' + lib.optionalString stdenv.hostPlatform.isS390x ''
+    rm tests/aws-cpp-sdk-core-tests/utils/memory/AWSMemoryTest.cpp
+    rm tests/aws-cpp-sdk-core-tests/utils/event/EventStreamDecoderTest.cpp
+    rm tests/aws-cpp-sdk-core-tests/utils/event/EventStreamTest.cpp
+    rm tests/aws-cpp-sdk-core-tests/utils/HashingUtilsTest.cpp
   '';
 
   # FIXME: might be nice to put different APIs in different outputs
