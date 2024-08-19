From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Mon, 19 Aug 2024 22:26:52 +0000
Message-ID: <335653.rc1722451750@nixpkgs.nixlore.dev>
In-Reply-To: <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1722451750
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +        default = "lubelogger";
> +        type = types.str;
> +      };
> +
> +      port = mkOption {
> +        description = "The TCP port Lubelogger will listen on.";
> +        default = 5000;
> +        readOnly = true; # Lubelogger does not allow you to configure the port it runs on

To customize Lubelogger's port, I think you can use the environment variable:
```nix
        Kestrel__Endpoints__Http__Url = "http://localhost:5003";
```
