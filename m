From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objection init at 1.11.0
Date: Thu, 25 Jan 2024 14:59:55 +0000
Message-ID: <283590.rc1466502671@nixpkgs.nixlore.dev>
In-Reply-To: <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev> <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590#discussion_r1466502671
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # i can't figure out how to fix tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Runtime mobile exploration";
> +    homepage = "https://github.com/sensepost/objection";
> +    changelog = "https://github.com/sensepost/objection/releases/tag/${version}";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
`gpl3` is deprecated. Please use `gpl3Only` (or `gpl3Plus`) instead.
https://github.com/NixOS/nixpkgs/blob/5604753fc0f039cc8310722e617cd6798d5a52bc/lib/licenses.nix#L1234-L1238
