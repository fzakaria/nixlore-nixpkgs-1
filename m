From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: 1.21.4.3 -> 1.21.4.4
Date: Mon, 26 Aug 2024 12:13:08 +0000
Message-ID: <337460.patch.965628fb5250@nixpkgs.nixlore.dev>
In-Reply-To: <337460@nixpkgs.nixlore.dev>
References: <337460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337460/commits/965628fb5250d19285fa90de2dabb1515ecaaacb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressing CVE-2024-39702
---
 pkgs/servers/http/openresty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 87cd8e4c53e3..0c1acdfe4e45 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -11,11 +11,11 @@
 callPackage ../nginx/generic.nix args rec {
   pname = "openresty";
   nginxVersion = "1.21.4";
-  version = "${nginxVersion}.3";
+  version = "${nginxVersion}.4";
 
   src = fetchurl {
     url = "https://openresty.org/download/openresty-${version}.tar.gz";
-    sha256 = "sha256-M6hMY8/Z5GsOXGLrLdx7gGi9ouFoYxQ0O4n8P/0kzdM=";
+    sha256 = "sha256-ZYkcPTvwEy2THl+QfX2ZdFXo2/UEE9PuZizeQd1VkJw=";
   };
 
   # generic.nix applies fixPatch on top of every patch defined there.
