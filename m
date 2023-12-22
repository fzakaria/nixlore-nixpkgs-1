From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: init at 20.6.1
Date: Fri, 22 Dec 2023 10:38:20 +0000
Message-ID: <275926.rc1434940185@nixpkgs.nixlore.dev>
In-Reply-To: <275926@nixpkgs.nixlore.dev>
References: <275926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275926#discussion_r1434940185
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/alvr.nix b/nixos/modules/programs/alvr.nix
> @@ -0,0 +1,40 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.alvr;
> +        defaultText = literalExpression "pkgs.alvr";
> +        description = lib.mdDoc ''
> +          The ALVR package to use.
> +        '';
> +      };

```suggestion
      package = mkPackageOption pkgs "alvr" { };
```
