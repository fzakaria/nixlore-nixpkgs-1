From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Tue, 27 Feb 2024 14:15:30 +0000
Message-ID: <289044.rc1504307905@nixpkgs.nixlore.dev>
In-Reply-To: <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1504307905
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Seekable, gzip compatible, compression format";
> +    homepage = "https://github.com/bauman/python-idzip";
> +    changelog = "https://github.com/bauman/python-idzip/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vizid ];
> +    platforms = platforms.all;

```suggestion
```
Since we use `buildPythonPackage`, we don't need to set meta.platforms.
https://github.com/NixOS/nixpkgs/blob/e0ab24c8ebb54145afa24b578cd5642d665ff27b/pkgs/development/interpreters/python/mk-python-derivation.nix#L321-L323
