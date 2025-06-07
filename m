From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 05:54:27 +0000
Message-ID: <404045.rc2133427322@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.8dc12689a0a6@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.8dc12689a0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133427322
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/local-audio-yomichan/default.nix b/pkgs/games/anki/addons/local-audio-yomichan/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yomidevs";
> +    repo = "local-audio-yomichan";
> +    rev = "34750f1d8ca1cb473128fea7976a4d981e5e78a4";
> +    sparseCheckout = [ "plugin" ];
> +    hash = "sha256-2gyggcvxParay+1B7Sg2COKyocoxaRO1WTz+ymdRp4w=";
> +  };
> +  sourceRoot = "source/plugin";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/plugin";
```
I think it is preferred to use `src.name` in sourceRoot when possible
