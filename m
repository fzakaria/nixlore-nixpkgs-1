From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Mon, 26 Aug 2024 22:02:04 +0000
Message-ID: <337116.rc1731875075@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1730256103@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1730256103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1731875075
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    })
> +  ];
> +  meta = {
> +    description = "A breathtaking 3D space game in the rings of Jupiter";
> +    homepage = "https://yunicode.itch.io/outgly";
> +    downloadPage = "https://codeberg.org/outfly/outfly/releases";
> +    changelog = "https://codeberg.org/outfly/outfly/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

The [Pixabay licence](https://pixabay.com/service/license-summary/), for reference. The two iffy parts seem to be:

> You cannot sell or distribute Content (either in digital or physical form) on a Standalone basis. Standalone means where no creative effort has been applied to the Content and it remains in substantially the same form as it exists on our website.

IIRC there is some font licence or similar that also prohibits verbatim redistribution that is considered FOSS because you can just make some trivial modification or bundle it with something else. So that might not be an issue. On the other hand:

> You cannot use Content in any immoral or illegal way, especially Content which features recognisable people.
> You cannot use Content in a misleading or deceptive way.
> You cannot use any of the Content as part of a trade-mark, design-mark, trade-name, business name or service mark.

Some of these use restrictions seem potentially problematic (e.g. “immoral” has shades of the infamous JSON “Don’t Be Evil” clause). So I’d say that the conservative thing to do would be to include the other normal licences and then a `lib.licenses.unfree` (or `lib.licenses.unfreeRedistributable`, but usually that implies permission for verbatim redistribution) for this Pixabay one.

It’s a pretty unfortunate licence but maybe upstream would be willing to replace those assets?

You could also separate out the assets into a different package to ensure that Hydra can still build the actual engine.
