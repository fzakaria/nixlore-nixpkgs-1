From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tayga: fix building with gcc14
Date: Sat, 28 Dec 2024 17:56:13 +0000
Message-ID: <368877.patch.adf29eeeb6dc@nixpkgs.nixlore.dev>
In-Reply-To: <368877@nixpkgs.nixlore.dev>
References: <368877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368877/commits/adf29eeeb6dcaf35202850edda9128eae0563287
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources for tayga haven't been updated since 2011, therefore it's
probably more reasonable to disable these errors during compilation
rather than patching.
---
 pkgs/by-name/ta/tayga/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
index f53491664732..4749fcee5042 100644
--- a/pkgs/by-name/ta/tayga/package.nix
+++ b/pkgs/by-name/ta/tayga/package.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-Kx95J6nS3P+Qla/zwnGSSwUsz9L6ypWIsndDGkTwAJw=";
   };
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-address-of-packed-member"
+    "-Wno-implicit-function-declaration"
+  ];
+
   passthru.tests.tayga = nixosTests.tayga;
 
   meta = with lib; {
