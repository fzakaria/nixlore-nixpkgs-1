From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 16 Jan 2025 07:40:55 +0000
Message-ID: <367106.rc1917887876@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1912477939@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1912477939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1917887876
X-GitHub-Login: b-m-f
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

@nbdd0121 can you add this to the release notes?
