From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nzbget: add option to override package
Date: Fri, 08 Nov 2024 12:07:28 +0000
Message-ID: <302204.rc1834298969@nixpkgs.nixlore.dev>
In-Reply-To: <302204.patch.be978743512b@nixpkgs.nixlore.dev>
References: <302204@nixpkgs.nixlore.dev> <302204.patch.be978743512b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302204#discussion_r1834298969
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -51,6 +51,8 @@ in
>            MainDir = "/data";
>          };
>        };
> +
> +      package = mkPackageOption pkgs "nzbget" { };

Could you move this between `enable` and `user`? It's not really a written rule, but I think it's generally a convention to have the `package` option right after the `enable` option.
