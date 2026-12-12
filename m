From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nsd: add protobufc to nativeBuildInputs
Date: Sat, 12 Dec 2026 01:15:42 +0000
Message-ID: <601119.patch.7040eeaa7b9d@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119/commits/7040eeaa7b9dc1cb82c2f4cb796fecfd67d27de1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this cross compiled build on `armv7l` fails to pick it up.
---
 pkgs/by-name/ns/nsd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 2486c61e50fa..9280191296e6 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     removeReferencesTo
   ]
-  ++ lib.optionals withDnstap [ protobuf ];
+  ++ lib.optionals withDnstap [
+    protobuf
+    protobufc
+  ];
 
   buildInputs = [
     libevent
