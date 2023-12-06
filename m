From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Wed, 06 Dec 2023 20:10:15 +0000
Message-ID: <272501.rc1417924120@nixpkgs.nixlore.dev>
In-Reply-To: <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1417924120
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options.services.rustdesk-server = with lib; with types; {
> +    enable = mkEnableOption "enable RustDesk";
> +
> +    package = mkOption {
> +      type = package;
> +      description = "The directus package to use";
> +      default = pkgs.rustdesk-server;
> +    };

Just a question - was the "directus" part intentional, or just a copy paste error?

```suggestion
    package = mkPackageOption pkgs "rustdesk-server" { };
```
