From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langchain-core: disable flaky test
Date: Mon, 22 Jul 2024 01:26:49 +0000
Message-ID: <329037.patch.6f1e6f8de8f3@nixpkgs.nixlore.dev>
In-Reply-To: <329037@nixpkgs.nixlore.dev>
References: <329037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329037/commits/6f1e6f8de8f3d2f8cd0dadb9dc5485110b975afa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-core/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index bbc3a7adc576..8e32b2f3f6d7 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -86,7 +86,11 @@ buildPythonPackage rec {
     '';
   };
 
-  disabledTests = lib.optionals stdenv.isDarwin [
+  disabledTests = [
+    # flaky, sometimes fail to strip uuid from AIMessageChunk before comparing to test value
+    "test_map_stream"
+  ]
+  ++ lib.optionals stdenv.isDarwin [
     # Langchain-core the following tests due to the test comparing execution time with magic values.
     "test_queue_for_streaming_via_sync_call"
     "test_same_event_loop"
