From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] rshim-user-space: mark as broken
Date: Wed, 05 Feb 2025 08:58:20 +0000
Message-ID: <379542.patch.094ddc36145a@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542/commits/094ddc36145a8e98354267e720a1a30fe159ad25
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/308527236

Compat is being worked on, but the patch for glibc 2.42 seems to crash
at runtime.
---
 pkgs/by-name/rs/rshim-user-space/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index bf6aa8541f39..07e6450858f5 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -107,5 +107,8 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       thillux
     ];
+    # Requires https://github.com/Mellanox/rshim-user-space/pull/276 for glibc-2.42,
+    # patch appears broken though.
+    broken = true;
   };
 }
