From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:01:12 +0000
Message-ID: <385143.rc1972096589@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970861529@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970861529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972096589
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                type = lib.types.package;
> +              };
> +
> +              config =
> +                let
> +                  desync =
> +                    if builtins.pathExists /var/lib/nixos/desyncs/${name}.nix then
> +                      import /var/lib/nixos/desyncs/${name}.nix

It does, but auto-upgrade already assumes channels AFAICT — there do seem to be something with flakes, but TBH it wouldn't surprise me if it were not possible to have this feature with flakes anyway… I must say I gave up on following all the flakes story quite a few years ago :laughing:
