From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Tue, 22 Jul 2025 01:13:40 +0000
Message-ID: <357480.rc2220725999@nixpkgs.nixlore.dev>
In-Reply-To: <357480.rc2218524623@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev> <357480.rc2218524623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#discussion_r2220725999
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -0,0 +1,155 @@
> [...]
> +          };
> +        };
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [

>  Maybe we can setup tuned-ppd if services.power-profiles-daemon is enabled?

Not possible, since if `services.power-profiles-daemon` is enabled, so are its effects

I've set the `enable` option of it to `false` here though, so it should override the `mkDefault true` in GNOME, Plasma, etc. and (assuming you haven't explicitly enabled `services.power-profiles-daemon`) make everything Just Work with only `services.tuned.enable`. This does have the side effect of showing an option declaration error before the nicer assertion message if you *have* explicitly enabled PPD though, which isn't great but probably worth it?
