From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] clickhouse: Disable chdig as it breaks the build with a bad checksum error
Date: Wed, 09 Jul 2025 16:42:01 +0000
Message-ID: <423835.patch.84a44b3c34d2@nixpkgs.nixlore.dev>
In-Reply-To: <423835@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835/commits/84a44b3c34d20bd26d2a079ca540e77969adfae6
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 00b435d801c9..45b91d2415d4 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -112,6 +112,7 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags =
     [
+      "-DENABLE_CHDIG=OFF"
       "-DENABLE_TESTS=OFF"
       "-DENABLE_DELTA_KERNEL_RS=0"
       "-DCOMPILER_CACHE=disabled"
