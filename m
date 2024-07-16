From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: remove kvm requirement when exporting images
Date: Tue, 16 Jul 2024 08:41:03 +0000
Message-ID: <314288.rc1678996552@nixpkgs.nixlore.dev>
In-Reply-To: <314288.patch.ba5ebb6fa32d@nixpkgs.nixlore.dev>
References: <314288@nixpkgs.nixlore.dev> <314288.patch.ba5ebb6fa32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314288#discussion_r1678996552
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -352,7 +353,10 @@ rec {
>          rm -rf $out
>          mv layer.tar $out
>        '';
> -    };
> +    }
> +    else runCommand ''exportImage'' {} ''

I think this is a little more correct:

```suggestion
    else runCommand name {} ''
```
