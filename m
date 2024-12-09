From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Mon, 09 Dec 2024 22:24:29 +0000
Message-ID: <363633.rc1876848082@nixpkgs.nixlore.dev>
In-Reply-To: <363633.patch.9d241e025d3c@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.patch.9d241e025d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1876848082
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
> @@ -32,17 +39,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      xmlstarlet
> +      common-updater-scripts
> +    ];
> +    text = ''
> +      version_major="${lib.versions.major finalAttrs.version}"
> +      url="https://www.macbartender.com/B2/updates/AppcastB$version_major.xml"
> +      version=$(curl -s "$url" | xmlstarlet sel -t -v '(//item)[last()]/sparkle:shortVersionString' -n)
> +      update-source-version bartender "$version" --file=./pkgs/by-name/ba/bartender/package.nix

```suggestion
      update-source-version bartender "$version"
```
`update-source-version` *should* also be able to find this on it's own. Correct me if I'm wrong though :p
