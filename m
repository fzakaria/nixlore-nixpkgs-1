From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Mon, 30 Jun 2025 07:14:25 +0000
Message-ID: <420506.rc2174386566@nixpkgs.nixlore.dev>
In-Reply-To: <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2174386566
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,116 @@ in
>              server.address = "0.0.0.0:${toString servicePort}";
>            };
>          };
> +
> +        environment.systemPackages =
> +          let
> +            # https://addons.mozilla.org/en-US/firefox/addon/omnom/
> +            addon = pkgs.fetchurl {

The derivation already [includes the addon](https://github.com/NixOS/nixpkgs/blob/30e2e2857ba47844aa71991daa6ed1fc678bcbb7/pkgs/by-name/om/omnom/package.nix#L75). Can't we just use that?
