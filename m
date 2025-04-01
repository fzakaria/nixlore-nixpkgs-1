From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Tue, 01 Apr 2025 13:04:06 +0000
Message-ID: <392018.rc2022815198@nixpkgs.nixlore.dev>
In-Reply-To: <392018.rc2022804411@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.rc2022804411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2022815198
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,331 @@
> [...]
> +        assertion = lib.all (name: name != "") (lib.attrNames enabledInstances);
> +        message = "All Anubis instances must have a non-empty name, for example `default`.";
> +      }
> +
> +      {
> +        assertion = lib.all (value: value.user == null -> value.dynamicUser) (
> +          lib.attrValues enabledInstances
> +        );

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=
