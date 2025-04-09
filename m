From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/whoami: init module
Date: Wed, 09 Apr 2025 15:45:56 +0000
Message-ID: <397396.rc2035656908@nixpkgs.nixlore.dev>
In-Reply-To: <397396.rc2035625207@nixpkgs.nixlore.dev>
References: <397396@nixpkgs.nixlore.dev> <397396.rc2035625207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397396#discussion_r2035656908
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whoami.nix b/nixos/modules/services/web-apps/whoami.nix
> @@ -0,0 +1,90 @@
> [...]
> +    enable = lib.mkEnableOption "whoami";
> +
> +    package = lib.mkPackageOption pkgs "whoami" { };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      description = "The port whoami should listen on.";
> +      default = 8000;

Listening on port 80 would require more privileges and I guess in most cases a reverse proxy like nginx is already using that. Of course we could just remove this default and force the user to specify a port, but I think most services do have a default port, so I just picked 8000 here.
