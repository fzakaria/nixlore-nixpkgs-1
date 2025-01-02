From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 02 Jan 2025 12:24:02 +0000
Message-ID: <367106.rc1900827946@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1897407225@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1897407225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1900827946
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -8,23 +8,31 @@ let
> [...]
>    kernels = (
>      pkgs.jupyter-kernel.create {
>        definitions = if cfg.kernels != null then cfg.kernels else pkgs.jupyter-kernel.default;
>      }
>    );
>  
> -  notebookConfig = pkgs.writeText "jupyter_config.py" ''
> -    ${cfg.notebookConfig}

The configuration file was changed in accordance with https://jupyter-notebook.readthedocs.io/en/latest/configuring/config_overview.html#jupyter-server
