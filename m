From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 05:59:09 +0000
Message-ID: <404045.rc2133434294@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133434294
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/recolor/default.nix b/pkgs/games/anki/addons/recolor/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AnKing-VIP";
> +    repo = "AnkiRecolor";
> +    rev = finalAttrs.version;
> +    sparseCheckout = [ "src/addon" ];
> +    hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
> +  };
> +  sourceRoot = "source/src/addon";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/src/addon";
```
