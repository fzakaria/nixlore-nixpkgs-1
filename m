From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 16 Aug 2025 11:19:11 +0000
Message-ID: <425219.rc2280384853@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280384853
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -32,12 +35,16 @@ let
> [...]
> -  yarnHash = "sha256-3G+9N3xOzog3XDCKDQJCY/6CB3i6oXixRgxEyv7OG3U=";
> +  srcHash = "sha256-DVQiKiMZ/lM/YDaPtBRVkG7Lcu+1p3BMFq6mD6eBKSg=";
> +  cargoHash = "sha256-H/xwPPL6VupSZGLPEThhoeMcg12FvAX3fmNM6zYfqRQ=";
> +  yarnHash = "sha256-Hb3HGIB0HPM6LXkfLIbPONFBTqWPdTrvYP2CeUsIVTE=";
> +  pythonDeps = map (meta: {
> +    url = meta.url;
> +    path = toString (fetchurl meta);
> +  }) (builtins.fromJSON (builtins.readFile ./uv-deps.json));

```suggestion
  }) (lib.importJSON ./uv-deps.json);
```
