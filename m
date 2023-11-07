From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Tue, 07 Nov 2023 10:34:12 +0000
Message-ID: <265694.rc1384711510@nixpkgs.nixlore.dev>
In-Reply-To: <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1384711510
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DTOR_DIR=${lib.makeBinPath [ tor ]}"
> +    "-DTOR_VERSION=${tor.version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A free Monero desktop wallet";
> +    homepage = "https://featherwallet.org/";
> +    changelog = "https://featherwallet.org/changelog/";

[The manual says](https://nixos.org/manual/nixpkgs/unstable/#var-meta-changelog) you *may* use expansion to refer to a specific version's changelog entry. For example:
```suggestion
    changelog = "https://featherwallet.org/changelog/#${finalAttrs.version}%20changelog";
```
