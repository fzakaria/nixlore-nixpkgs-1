From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nettee: 0.3.4 -> 0.3.5, switch to SourceForge, fix build
Date: Tue, 25 Mar 2025 22:33:38 +0000
Message-ID: <393218.rc2013026524@nixpkgs.nixlore.dev>
In-Reply-To: <393218.patch.25feed0b26a8@nixpkgs.nixlore.dev>
References: <393218@nixpkgs.nixlore.dev> <393218.patch.25feed0b26a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393218#discussion_r2013026524
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nettee/package.nix b/pkgs/by-name/ne/nettee/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url = "mirror://sourceforge/nettee/nettee-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-WeZ18CLexdWy8RlHNh0Oo/6KXxzShZT8/xklAWyB8ss=";
> +  };
> +
> +  patches = [ ./fix-cmake-output.patch ];
> +
> +  nativeBuildInputs = [ cmake ];
> +

```suggestion
  # additional shell scripts require accudate (not in nixpkgs)
  postInstall = ''
    rm $out/bin/*.sh
  '';
```
No point in having these scripts then, I would think.
