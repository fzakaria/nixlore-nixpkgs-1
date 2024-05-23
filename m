From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f3d: condition autoPatchelfHook on isElf
Date: Thu, 23 May 2024 09:18:47 +0000
Message-ID: <313938.patch.67d4cea69dcb@nixpkgs.nixlore.dev>
In-Reply-To: <313938@nixpkgs.nixlore.dev>
References: <313938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313938/commits/67d4cea69dcbfbc8bf30e8ac2c39f6c75bbf1c05
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix darwin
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
