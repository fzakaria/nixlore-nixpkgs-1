From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nginx-sandbox: remove broken test and move the sandboxing test to the openresty test
Date: Fri, 20 Oct 2023 17:19:09 +0000
Message-ID: <262254.c1773112548@nixpkgs.nixlore.dev>
In-Reply-To: <262254@nixpkgs.nixlore.dev>
References: <262254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262254#issuecomment-1773112548
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working variant:
```diff
diff --git a/nixos/tests/nginx-sandbox.nix b/nixos/tests/nginx-sandbox.nix
index 92ba30a09cf9..b59d9296e8a1 100644
--- a/nixos/tests/nginx-sandbox.nix
+++ b/nixos/tests/nginx-sandbox.nix
@@ -7,17 +7,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   # This test checks the creation and reading of a file in sandbox mode. Used simple lua script.

   nodes.machine = { pkgs, ... }: {
-    nixpkgs.overlays = [
-      (self: super: {
-        nginx-lua = super.nginx.override {
-          modules = [
-            pkgs.nginxModules.lua
-          ];
-        };
-      })
-    ];
     services.nginx.enable = true;
-    services.nginx.package = pkgs.nginx-lua;
+    services.nginx.package = pkgs.openresty;
     services.nginx.virtualHosts.localhost = {
       extraConfig = ''
         location /test1-write {

```
