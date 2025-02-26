From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:11:08 +0000
Message-ID: <385143.rc1972109583@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970876915@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970876915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972109583
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                        desyncAge = 0;
> +                        path = config.defaultPath;
> +                      };
> +                in
> +                {
> +                  desyncAge = desync.desyncAge;
> +                  path = desync.path;
> +                  pkgs = config.pkgsFor desync.path;

The goal here is to have an evaluated version of the packages that is from the latest working desync version. This version is recorded in the desync file, hence this choice :)
