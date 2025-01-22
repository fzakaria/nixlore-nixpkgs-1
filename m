From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] restinio: fix darwin
Date: Wed, 22 Jan 2025 23:57:40 +0000
Message-ID: <375955.patch.97ae8286a5d9@nixpkgs.nixlore.dev>
In-Reply-To: <375955@nixpkgs.nixlore.dev>
References: <375955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375955/commits/97ae8286a5d9c51d8c2bf48d39629b7f174dbc61
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restinio/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 005c147e13ff..4fda8d50d2fd 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -82,6 +82,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   enableParallelChecking = false;
+  __darwinAllowLocalNetworking = true;
+  preCheck =
+    let
+      disabledTests =
+        [ ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # Tests that fail with error: 'unable to write: Operation not permitted'
+          "HTTP echo server"
+          "single_thread_connection_limiter"
+          "simple sendfile"
+          "simple sendfile with std::filesystem::path"
+          "sendfile the same file several times"
+          "sendfile 2 files"
+          "sendfile offsets_and_size"
+          "sendfile chunks"
+          "sendfile with partially-read response"
+        ];
+      excludeRegex = "^(${builtins.concatStringsSep "|" disabledTests})";
+    in
+    lib.optionalString (builtins.length disabledTests != 0) ''
+      checkFlagsArray+=(ARGS="--exclude-regex '${excludeRegex}'")
+    '';
 
   meta = with lib; {
     description = "Cross-platform, efficient, customizable, and robust asynchronous HTTP(S)/WebSocket server C++ library";
