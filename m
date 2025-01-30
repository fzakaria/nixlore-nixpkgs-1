From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Thu, 30 Jan 2025 22:41:13 +0000
Message-ID: <374070.rc1936388039@nixpkgs.nixlore.dev>
In-Reply-To: <374070.patch.77163c220560@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.patch.77163c220560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1936388039
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,166 @@
> [...]
> +  utils,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.recyclarr;
> +  format = pkgs.formats.yaml { };
> +  configPath = "/var/lib/recyclarr/config.json";

See, this is where I'm wondering whether having `cfg.workingDir` is useful: it makes handling the configuration with secrets more compilcated (where do we store it, in `workingDir` or in a `StateDirectory`? What if they're the same? etc...)

At the very least, given that you don't have a `StateDirectory` in your service, this path isn't guaranteed to exist.

IMO I'd just remove `workingDir`, use `StateDirectory = "recyclarr"` (which allows us to remove the `tempfiles` rule) and tell it to use `/var/lib/recyclarr`.

If you have strong feelings against it, please at least handle the configuration path correctly for non-default `workingDir` values.
