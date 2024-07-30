From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 22:02:19 +0000
Message-ID: <325541.rc1697653245@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695223636@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695223636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697653245
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +  ];
> +
> +  # relax dependency constraint for mistletoe
> +  # https://github.com/WeblateOrg/weblate/commit/50df46a25dda2b7b39de86d4c65ecd7a685f62e6
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"mistletoe>=1.3.0,<1.4"' '"mistletoe>=1.3.0,<1.5"'
> +  '';

This certainly would be less work, but obviously produces nastier build (or runtime) errors. I don't really have a taste in this, just made the experience in the past that people here preferred more constraints than less (though tbf that was in the `haskellPackages` set). If you'd prefer `pythonRelaxDeps` I'd use that, just give me the call.
