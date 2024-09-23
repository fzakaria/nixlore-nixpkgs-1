From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: add riscv64-linux to platforms
Date: Mon, 23 Sep 2024 07:57:09 +0000
Message-ID: <343907.patch.b00642038356@nixpkgs.nixlore.dev>
In-Reply-To: <343907@nixpkgs.nixlore.dev>
References: <343907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343907/commits/b0064203835621b3da64d703fb64e87468825f50
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 49742ca8b989..9ffa9becb93e 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -651,6 +651,9 @@ stdenv.mkDerivation (finalAttrs: {
         "armv7l-linux"
         "armv6l-linux"
         "powerpc64le-linux"
+      ]
+      ++ lib.optionals atLeast17 [
+        "riscv64-linux"
       ];
     # OpenJDK 8 was broken for musl at 2024-01-17. Tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/281618
