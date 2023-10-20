From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nginx-sandbox: remove broken test and move the sandboxing test to the openresty test
Date: Fri, 20 Oct 2023 18:00:11 +0000
Message-ID: <262254.c1773168964@nixpkgs.nixlore.dev>
In-Reply-To: <262254@nixpkgs.nixlore.dev>
References: <262254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262254#issuecomment-1773168964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working variant:
> 
> ```diff
> diff --git a/nixos/tests/nginx-sandbox.nix b/nixos/tests/nginx-sandbox.nix
> index 92ba30a09cf9..b59d9296e8a1 100644
> --- a/nixos/tests/nginx-sandbox.nix
> +++ b/nixos/tests/nginx-sandbox.nix
> @@ -7,17 +7,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    # This test checks the creation and reading of a file in sandbox mode. Used simple lua script.
> 
>    nodes.machine = { pkgs, ... }: {
> -    nixpkgs.overlays = [
> -      (self: super: {
> -        nginx-lua = super.nginx.override {
> -          modules = [
> -            pkgs.nginxModules.lua
> -          ];
> -        };
> -      })
> -    ];
>      services.nginx.enable = true;
> -    services.nginx.package = pkgs.nginx-lua;
> +    services.nginx.package = pkgs.openresty;
>      services.nginx.virtualHosts.localhost = {
>        extraConfig = ''
>          location /test1-write {
> ```

Is there something relevant being tested that isn't tested by https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/openresty-lua.nix
