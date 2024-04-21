From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clatd: add module and test
Date: Sun, 21 Apr 2024 21:57:04 +0000
Message-ID: <305844.rc1573930403@nixpkgs.nixlore.dev>
In-Reply-To: <305844.patch.16a9328410d9@nixpkgs.nixlore.dev>
References: <305844@nixpkgs.nixlore.dev> <305844.patch.16a9328410d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305844#discussion_r1573930403
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
> @@ -0,0 +1,225 @@
> [...]
> +          ];
> +          routes = [
> +            { routeConfig = { Destination = "::/0"; Gateway = "2001:db8::1"; }; }
> +          ];
> +        };
> +      };
> +
> +      systemd.services.clatd = {

Can we factor this out into a module? I don't think many options would be required, just an `enable` and `settings`, where `settings` can be translated to a config file for clatd using `pkgs.formats.keyValue`
