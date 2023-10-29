From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 14:48:36 +0000
Message-ID: <263188.rc1375451501@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375446602@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375446602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375451501
X-GitHub-Login: Munksgaard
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

And then the description for this option should probably include a big fat "DO NOT USE". Kind of like this warning in the gitea service: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/misc/gitea.nix#L132-L134
