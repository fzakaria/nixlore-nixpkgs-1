From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 14:20:49 +0000
Message-ID: <263188.rc1375446602@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375446602
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    port = mkOption {
> +      type = with types; nullOr port;
> +      default = 8080;
> +      description = "The port to start the web application on.";
> +    };
> +
> +    cookie = mkOption {

unless I remember incorrectly, this is supposed to be a secret. Having it in the nix store is not ideal.
if you don't mind, let's reduce the number of arguments in this module to the minimum (only address, and port) and just add another attribute called extraArguments or extraOptions, that contains an attribute set that can be merged with the others in gnucommandlineshell.
having cookie here would suggest that storing a secret here is a good idea.
