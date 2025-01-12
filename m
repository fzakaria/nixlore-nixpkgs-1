From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Sun, 12 Jan 2025 17:59:48 +0000
Message-ID: <367106.rc1912502849@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1912477939@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1912477939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1912502849
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -2,29 +2,38 @@
> [...]
>    );
>  
> -  notebookConfig = pkgs.writeText "jupyter_config.py" ''
> +  notebookConfig = pkgs.writeText "jupyter_server_config.py" ''
>      ${cfg.notebookConfig}
> -
> -    c.NotebookApp.password = ${cfg.password}
> +    c.ServerApp.password = "${cfg.password}"

That only mentions about Jupyter 7 changes, not about the quoting behaviour change.
