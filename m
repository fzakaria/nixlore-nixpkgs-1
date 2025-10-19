From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 16:01:32 +0000
Message-ID: <424188.rc2443377022@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443377022
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +        Use this to inject secrets, e.g. database or auth credentials out of band.
> +
> +        Refer to the [documentation](https://lennart-k.github.io/rustical/installation/configuration/#environment-variables) for options.
> +      '';
> +    };
> +    environment = mkOption {
> +      type = attrsOf (either int str);

`systemd.services.<name>.environment` does not handle `int` out of the box. Either you need to preprocess this attrset before giving it to systemd, or just encourage people to use strings for now.
