From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] vector: replace vendored with system libcurl
Date: Fri, 08 Nov 2024 05:11:15 +0000
Message-ID: <354399.patch.e973244bc08f@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/e973244bc08f4da66c1420f5b9205390fe4ff8bf
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index cdb6f42db918..155bdf4e94c5 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  curl,
   openssl,
   protobuf,
   rdkafka,
@@ -62,8 +63,10 @@ rustPlatform.buildRustPackage {
     ]
     # Provides the mig command used by the build scripts
     ++ lib.optional stdenv.hostPlatform.isDarwin darwin.bootstrap_cmds;
+
   buildInputs =
     [
+      curl
       oniguruma
       openssl
       protobuf
