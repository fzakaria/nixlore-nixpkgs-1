From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:47:33 +0000
Message-ID: <419487.rc2163335142@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163335142
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    wrapGAppsHook4
> +  ];
> +
> +  src = fetchgit {
> +    url = "https://git.launchpad.net/timekpr-next";
> +    tag = "v0.5.8";
> +    hash = "sha256-Y0jAKl553HjoP59wJnKBKq4Ogko1cs8uazW2dy7AlBo=";
> +  };

I would usually try to keep `pname`, `version` and `src` together at the top.

These are probably the most important attributes, and `src` and `version` will be modified every time the package is updated.

---

Additionally, adding a `passthru.updateScript` may be useful, as ryanbot will run it periodically to create update PRs for you.

I'd usually add passthrus immediately before `meta`, near the bottom.

```nix
passthru.updateScript = nix-update-script { };
```

https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts
