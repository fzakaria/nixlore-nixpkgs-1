From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 05:52:26 +0000
Message-ID: <417076.rc2149099866@nixpkgs.nixlore.dev>
In-Reply-To: <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2149099866
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nipap.nix b/nixos/modules/services/web-apps/nipap.nix
> @@ -0,0 +1,340 @@
> [...]
> +    nipap-www = {
> +      enable = lib.mkEnableOption "nipap-www server";
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.nipap-www;
> +        defaultText = lib.literalExpression "pkgs.nipap-www";
> +        description = "nipap-www package to use.";
> +      };

```suggestion
      package = lib.mkPackageOption pkgs "nipap-www" { };
```
