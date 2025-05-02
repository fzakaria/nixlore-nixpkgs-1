From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 05:03:30 +0000
Message-ID: <329496.rc2071099498@nixpkgs.nixlore.dev>
In-Reply-To: <329496.r2811098293@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.r2811098293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2071099498
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs.nix b/nixos/tests/lemurs.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    nodes.machine =
> +      { pkgs, lib, ... }:
> +      {
> +        users.users.alice = {
> +          isNormalUser = true;
> +          password = "foobar";
> +        };

This is used in other tests, I figure it would be best to use here as well?
```suggestion
        imports = [ ./common/user-account.nix ];
```
