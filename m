From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Mon, 25 Mar 2024 19:14:11 +0000
Message-ID: <296852.rc1538112523@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.cef226e55339@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.cef226e55339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1538112523
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/microsocks.nix b/nixos/modules/services/networking/microsocks.nix
> @@ -0,0 +1,140 @@
> [...]
> +      groups = mkIf (cfg.group == "microsocks") {
> +        microsocks = {};
> +      };
> +    };
> +    systemd.services.microsocks = {
> +      enable = true;
> +      description = "a tiny socks server";
> +      after = ["network.target"];

```suggestion
      after = [ "network.target" ];
```
