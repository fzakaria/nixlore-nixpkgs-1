From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awakened-poe-trade: init at 3.25.102
Date: Sun, 15 Dec 2024 16:29:23 +0000
Message-ID: <341252.rc1885757698@nixpkgs.nixlore.dev>
In-Reply-To: <341252.patch.4c8f86f68152@nixpkgs.nixlore.dev>
References: <341252@nixpkgs.nixlore.dev> <341252.patch.4c8f86f68152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341252#discussion_r1885757698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/SnosMe/awakened-poe-trade/releases/download/v${version}/Awakened-PoE-Trade-${version}.AppImage";
> +    hash = "sha256-lcdKJ+B8NQmyMsv+76+eeESSrfR/7Mq6svO5VKaoNUY=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    name = "${pname}-${version}";
> +    inherit src;

This fails evaluation for me. I think, didn't test, you need to do today:

```suggestion
    inherit pname src version;
```
