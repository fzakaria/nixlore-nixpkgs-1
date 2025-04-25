From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cwcwidth: fix on darwin, cleanup
Date: Fri, 25 Apr 2025 15:17:00 +0000
Message-ID: <401781.rc2060441103@nixpkgs.nixlore.dev>
In-Reply-To: <401781.patch.214336134a5e@nixpkgs.nixlore.dev>
References: <401781@nixpkgs.nixlore.dev> <401781.patch.214336134a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401781#discussion_r2060441103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -1,49 +1,56 @@
> [...]
> -    # https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827186298
> -    export HOME=$(mktemp -d)
> -    cp -r $TMP/$sourceRoot/tests $HOME
> -    pushd $HOME
> -
> -    # locale settings used by upstream, has the effect of skipping
> -    # otherwise-failing tests on darwin
> +    rm -rf cwcwidth

```suggestion
    # prevent import shadow
    rm -rf cwcwidth
```
