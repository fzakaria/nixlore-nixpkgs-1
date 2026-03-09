From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Mon, 09 Mar 2026 00:34:24 +0000
Message-ID: <425219.rc2902683635@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2902683635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -32,12 +34,16 @@ let
> [...]
> -  yarnHash = "sha256-3G+9N3xOzog3XDCKDQJCY/6CB3i6oXixRgxEyv7OG3U=";
> +  srcHash = "sha256-nWxRr55Hm40V3Ijw+WetBKNoreLpcvRscgbOZa0REcY=";
> +  cargoHash = "sha256-H/xwPPL6VupSZGLPEThhoeMcg12FvAX3fmNM6zYfqRQ=";
> +  yarnHash = "sha256-adHnV345oDm20R8zGdEiEW+8/mTQAz4oxraybRfmwew=";
> +  pythonDeps = map (meta: {
> +    url = meta.url;
> +    path = toString (fetchurl meta);
> +  }) (lib.importJSON ./uv-deps.json);

This is not acceptable. Use the existing Python package set and override the packages of which you need a specific version. We rejected packages using poetry2nix a while ago and this is even worse since it's a homegrown solution.
