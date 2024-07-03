From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Wed, 03 Jul 2024 10:24:49 +0000
Message-ID: <324083.rc1663961382@nixpkgs.nixlore.dev>
In-Reply-To: <324083.rc1663943064@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev> <324083.rc1663943064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#discussion_r1663961382
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -353,4 +353,6 @@ in
>        ) (attrNames cfg.configs);
>      }
>    );
> +
> +  meta.maintainers = [ maintainers.Djabx ];

https://nix.dev/guides/best-practices.html#with-scopes

To clarify, you can use `with`, just avoid nesting it.

New code relying on nested `with` adds debt. Even the references you added shouldn't rely on with. But still. I don't want to refactor the world here. I'm mentioning these things for awareness, you won't be touching these things once but multiple times over.
