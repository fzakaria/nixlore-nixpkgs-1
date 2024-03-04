From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-agecrypt: init at unstable-2023-07-14
Date: Mon, 04 Mar 2024 22:53:06 +0000
Message-ID: <293046.rc1511900122@nixpkgs.nixlore.dev>
In-Reply-To: <293046@nixpkgs.nixlore.dev>
References: <293046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293046#discussion_r1511900122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2203,6 +2203,10 @@ with pkgs;
>    # Git with SVN support, but without GUI.
>    gitSVN = lowPrio (git.override { svnSupport = true; });
>  
> +  git-agecrypt = callPackage ../by-name/gi/git-agecrypt/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Security;
> +  };
> +

```suggestion
```

It isn't really recommended to inherit and then we can fully use by-name
