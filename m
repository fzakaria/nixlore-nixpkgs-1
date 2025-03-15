From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: Throw on unsupported systems
Date: Sat, 15 Mar 2025 15:56:19 +0000
Message-ID: <390170.patch.972cb1ed6622@nixpkgs.nixlore.dev>
In-Reply-To: <390170@nixpkgs.nixlore.dev>
References: <390170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390170/commits/972cb1ed66227b60bfccf64563f3fdda91bc4214
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/anytype-heart/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anytype/anytype-heart/default.nix b/pkgs/by-name/an/anytype/anytype-heart/default.nix
index 47009e9eab16..8f8fe2b3586c 100644
--- a/pkgs/by-name/an/anytype/anytype-heart/default.nix
+++ b/pkgs/by-name/an/anytype/anytype-heart/default.nix
@@ -28,7 +28,9 @@ let
       x86_64-darwin = "darwin-amd64";
       aarch64-darwin = "darwin-arm64";
     }
-    .${stdenv.hostPlatform.system};
+    .${stdenv.hostPlatform.system}
+      or (throw "anytype-heart not supported on ${stdenv.hostPlatform.system}");
+
 in
 buildGoModule {
   inherit pname version src;
