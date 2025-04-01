From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Tue, 01 Apr 2025 12:57:44 +0000
Message-ID: <392018.rc2022804411@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2022804411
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

I would not expose disabling DynamicUser at all and enable it always. Then you don't need this assertion at all, and the example in the docs doesn't have to show anything about users.

DynamicUser will use an existing User/Group if they already exist, so it's sufficient to take your user/group from the submodule options and put them the service.
