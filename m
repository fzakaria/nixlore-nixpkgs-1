From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 02 Jan 2025 18:40:37 +0000
Message-ID: <367106.rc1901160857@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1897407225@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1897407225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1901160857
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

Ah, I see it now, thanks.

I’ll add it back in.
What’s your opinion on order?

Should the notebook config come after, or before the password? 
I couldn’t find how the jupyter project handles options that are defined multiple times in the jupyter docs.

Can you think of a good way to get this done in Nix? 
This being an assurance, that **cfg.password** does not get overwritten by an option in **cfg.notebookConfig**.
