From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 02 Jan 2025 18:46:28 +0000
Message-ID: <367106.rc1901165006@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1897407225@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1897407225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1901165006
X-GitHub-Login: JohnRTitor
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

I'd preserve the original order. 

> Can you think of a good way to get this done in Nix?

There's not any direct approach to this AFAIK.

We can simply ask the users to not set their passwords through `notebookConfig` suboption and instead use the `password` suboption, just add a line to that option's description.
