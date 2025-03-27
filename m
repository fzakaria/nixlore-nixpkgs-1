From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pulumi: add pulumiPackages.pulumi-{go,nodejs,python} to passthru.tests
Date: Thu, 27 Mar 2025 13:47:28 +0000
Message-ID: <393740.patch.cc4b71fb86d0@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740/commits/cc4b71fb86d0ce53a824c2d9dfeab2faa383ee76
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 3bae75a1776b..a4059d65c305 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -10,6 +10,7 @@
   callPackage,
   testers,
   pulumi,
+  pulumiPackages,
   python3Packages,
   nix-update-script,
   _experimental-update-script-combinators,
@@ -141,6 +142,8 @@ buildGoModule rec {
         version = "v${version}";
         command = "PULUMI_SKIP_UPDATE_CHECK=1 pulumi version";
       };
+      # Test building packages that reuse our version and src.
+      inherit (pulumiPackages) pulumi-go pulumi-nodejs pulumi-python;
       # Pulumi currently requires protobuf4, but Nixpkgs defaults to a newer
       # version. Test that we can actually build the package with protobuf4.
       # https://github.com/pulumi/pulumi/issues/16828
