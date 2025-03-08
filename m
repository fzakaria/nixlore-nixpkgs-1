From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: set right data dir (NixOS#377585)
Date: Sat, 08 Mar 2025 12:46:41 +0000
Message-ID: <383764.rc1986071434@nixpkgs.nixlore.dev>
In-Reply-To: <383764.patch.b3fed22ea8c2@nixpkgs.nixlore.dev>
References: <383764@nixpkgs.nixlore.dev> <383764.patch.b3fed22ea8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383764#discussion_r1986071434
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -167,10 +167,15 @@ in
>            group = config.users.users.${config.services.greetd.settings.default_session.user}.group;
>            mode = "0755";
>          };
> +        dataDir =
> +          if lib.versionAtLeast (cfg.package.version) "0.2.0" then

I don't think anyone would use newer version of NixOS modules combined with older version of packages. So this may not be necessary.
