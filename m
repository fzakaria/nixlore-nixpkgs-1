From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.opentelemetry-proto: fix `protobuf` version
Date: Tue, 15 Oct 2024 09:09:53 +0000
Message-ID: <348738.patch.cd72fbd09acc@nixpkgs.nixlore.dev>
In-Reply-To: <348738@nixpkgs.nixlore.dev>
References: <348738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348738/commits/cd72fbd09acc30c6f543c9065fdc375a4c159f65
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires protobuf <5.0 and >=3.19, therefore setting
the `protobuf` dependency to `protobuf4`.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59acc25ce694..b4c5e9de6b91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9427,7 +9427,9 @@ self: super: with self; {
 
   opentelemetry-propagator-aws-xray = callPackage ../development/python-modules/opentelemetry-propagator-aws-xray { };
 
-  opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
+  opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto {
+    protobuf = protobuf4;
+  };
 
   opentelemetry-semantic-conventions = callPackage ../development/python-modules/opentelemetry-semantic-conventions { };
 
