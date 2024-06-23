From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] svt-av1: disable pie hardening flag on darwin
Date: Sun, 23 Jun 2024 16:13:28 +0000
Message-ID: <321994.patch.3477f37c6236@nixpkgs.nixlore.dev>
In-Reply-To: <321994@nixpkgs.nixlore.dev>
References: <321994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321994/commits/3477f37c62362f3470013765c5dcd5c48f0d8125
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/svt-av1/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
index d84200c3847c..4b5b9aa69327 100644
--- a/pkgs/tools/video/svt-av1/default.nix
+++ b/pkgs/tools/video/svt-av1/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
+  hardeningDisable = lib.optionals stdenv.isDarwin [
+    "pie"
+  ];
+
   cmakeFlags = [
     "-DSVT_AV1_LTO=ON"
   ];
