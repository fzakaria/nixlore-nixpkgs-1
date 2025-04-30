From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 07:19:35 +0000
Message-ID: <401798.rc2068037836@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067564429@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067564429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068037836
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +  gunicornSettingsFile = pkgs.writeText "gunicorn-settings.py" ''
> +    bind = [ "${cfg.bind}" ]
> +    name = "impress"
> +    python_path = "${cfg.backendPackage}/lib/docs/src/"
> +
> +    graceful_timeout = 90
> +    timeout = 90
> +    workers = 3

Well, it appears to me that having a config file is not necessary because gunicorn provides all the options in command line. And with the `extraArgs` it will be easily customizable.
