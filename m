From: "Carlos O'Ryan" <coryan@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/libraries/google-cloud-cpp/default.nix
Date: Tue, 27 Feb 2024 01:48:37 +0000
Message-ID: <291716.patch.73afd7320e77@nixpkgs.nixlore.dev>
In-Reply-To: <291716@nixpkgs.nixlore.dev>
References: <291716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291716/commits/73afd7320e7748cf1785e188e2e4319ddd1609e8
X-GitHub-Login: coryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/google-cloud-cpp/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index d1464a92aef0..7aad649e6c5d 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -112,10 +112,9 @@ stdenv.mkDerivation rec {
     runHook preInstallCheck
 
     # Disable any integration tests, which need to contact the internet.
-    # Also disable the `storage_benchmark_*` tests. With Protobuf < v23.x they
-    # require -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=ON. With
-    # Protobuf  >= v23.x they require They require setting
-    # -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=OFF
+    # Also disable the `storage_benchmark_*` tests. 
+    # With Protobuf < 23.x they require -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=ON.
+    # With Protobuf >= 23.x they require They require setting -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=OFF
     ctest --label-exclude integration-test --exclude-regex storage_benchmarks_
 
     runHook postInstallCheck
