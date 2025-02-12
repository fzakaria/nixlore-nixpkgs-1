From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Wed, 12 Feb 2025 15:54:03 +0000
Message-ID: <378992.rc1952929576@nixpkgs.nixlore.dev>
In-Reply-To: <378992.rc1950731650@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.rc1950731650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1952929576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
> +  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
> +  postPatch = ''
> +    for file in Modules/objc/test/*.m; do
> +      substituteInPlace "$file" --replace "[[clang::suppress]]" ""
> +    done

something like this:

```
for file in $(grep "[[clang::suppress]]" Modules/objc/test/*.m); do
```

Not sure if that is better though, just an idea
