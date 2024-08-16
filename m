From: "kfiven" <kfiven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinny-desktop: 4.0.3 -> 4.1.0, use hashRouter
Date: Fri, 16 Aug 2024 15:47:47 +0000
Message-ID: <334805.rc1720020528@nixpkgs.nixlore.dev>
In-Reply-To: <334805.patch.b26ca1d0713d@nixpkgs.nixlore.dev>
References: <334805@nixpkgs.nixlore.dev> <334805.patch.b26ca1d0713d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334805#discussion_r1720020528
X-GitHub-Login: kfiven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    let
> +      cinny' =
> +        assert lib.assertMsg (
> +          cinny.version == version
> +        ) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
> +        cinny.override {
> +          conf = {
> +            hashRouter.enable = true;

```suggestion
            hashRouter.enabled = true;
```
