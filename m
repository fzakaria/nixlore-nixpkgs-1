From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:44:58 +0000
Message-ID: <309586.rc1591197772@nixpkgs.nixlore.dev>
In-Reply-To: <309586.patch.a23b904c8b72@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.patch.a23b904c8b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591197772
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
> @@ -1,53 +1,75 @@
> [...]
> -    license = licenses.bsd3;
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> -    maintainers = [ ];
> +    license = lib.licenses.bsd3;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];

```suggestion
```
I think we can remove this restriction. It seems to be able to build on aarch64.
