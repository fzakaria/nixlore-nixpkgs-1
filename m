From: "Wladislav Artsimovich" <60887273+FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update http_proxy_connect_module_generic to allow HTTP CONNECT to be used with up to NGINX v1.27
Date: Mon, 28 Oct 2024 13:16:36 +0000
Message-ID: <351880.patch.0eb957dce5eb@nixpkgs.nixlore.dev>
In-Reply-To: <351880@nixpkgs.nixlore.dev>
References: <351880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351880/commits/0eb957dce5ebe4b83c65c03165fcf8f14f5f33a7
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 3a29bd72b44e..6c6f80d5434c 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -315,6 +315,14 @@ let self = {
     supports = with lib.versions; version: major version == "1" && minor version == "25";
   };
 
+  http_proxy_connect_module_v26 = http_proxy_connect_module_generic "proxy_connect_rewrite_102101" // {
+    supports = with lib.versions; version: major version == "1" && minor version == "26";
+  };
+
+  http_proxy_connect_module_v27 = http_proxy_connect_module_generic "proxy_connect_rewrite_102101" // {
+    supports = with lib.versions; version: major version == "1" && minor version == "27";
+  };
+
   ipscrub = {
     name = "ipscrub";
     src = fetchFromGitHub {
