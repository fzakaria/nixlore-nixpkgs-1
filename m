From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-proto: use protobuf4
Date: Thu, 17 Oct 2024 21:01:42 +0000
Message-ID: <349365.patch.97c03bc6a5c5@nixpkgs.nixlore.dev>
In-Reply-To: <349365@nixpkgs.nixlore.dev>
References: <349365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349365/commits/97c03bc6a5c59531d9d7f6f99cd1586716105da8
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opentelemetry-proto doesn't support Protobuf 5 yet.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf85502d987a..2f8c4b635f89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9429,7 +9429,9 @@ self: super: with self; {
 
   opentelemetry-propagator-aws-xray = callPackage ../development/python-modules/opentelemetry-propagator-aws-xray { };
 
-  opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
+  opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto {
+    protobuf = protobuf4;
+  };
 
   opentelemetry-semantic-conventions = callPackage ../development/python-modules/opentelemetry-semantic-conventions { };
 
