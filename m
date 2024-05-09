From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Thu, 09 May 2024 22:30:52 +0000
Message-ID: <306516.rc1596058579@nixpkgs.nixlore.dev>
In-Reply-To: <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596058579
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/blenderfarm.nix b/nixos/modules/services/misc/blenderfarm.nix
> @@ -0,0 +1,141 @@
> [...]
> +, pkgs
> +, ...
> +}:
> +let
> +  cfg = config.services.blenderfarm;
> +  json = pkgs.formats.json { };
> +  configFile = json.generate "ServerSettings" (defaultConfig // cfg.ServerConfig);
> +  defaultConfig = {

Is this actually necessary? I'm pretty sure you can just supply `{}` as a default
