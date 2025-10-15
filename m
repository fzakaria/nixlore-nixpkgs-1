From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Wed, 15 Oct 2025 16:24:17 +0000
Message-ID: <411771.rc2433250272@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2433250272
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +        User = "perses";
> +        DynamicUser = true;
> +        Restart = "on-failure";
> +        RuntimeDirectory = "perses";
> +        RuntimeDirectoryMode = "0755";
> +        StateDirectory = "perses";
> +        WorkingDirectory = "%S/%N";

Nit: the name of the directory is specified by `StateDirectory`, so it would make more sense for this to be set to `%S/${StateDirectory}` (with `rec`)
