From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f3d: condition autoPatchelfHook on isElf
Date: Sat, 25 May 2024 05:15:47 +0000
Message-ID: <314499.patch.918d0956655f@nixpkgs.nixlore.dev>
In-Reply-To: <314499@nixpkgs.nixlore.dev>
References: <314499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314499/commits/918d0956655f52ba9c071d83fe24a042dd3fe29f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix darwin

(cherry picked from commit 67d4cea69dcbfbc8bf30e8ac2c39f6c75bbf1c05)
---
 pkgs/applications/graphics/f3d/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
index 3b45ca987f1a..5edbd078cd01 100644
--- a/pkgs/applications/graphics/f3d/default.nix
+++ b/pkgs/applications/graphics/f3d/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     cmake
     help2man
     gzip
+  ] ++ lib.optionals stdenv.hostPlatform.isElf [
     # https://github.com/f3d-app/f3d/pull/1217
     autoPatchelfHook
   ];
