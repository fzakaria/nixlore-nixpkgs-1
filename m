From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Thu, 21 Nov 2024 20:08:37 +0000
Message-ID: <349714.rc1852800820@nixpkgs.nixlore.dev>
In-Reply-To: <349714.rc1852580655@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.rc1852580655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1852800820
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [
> +    qt6Packages.qtmultimedia
> +    qt6Packages.qtbase
> +    qt6Packages.qtsvg
> +  ];
> +
> +  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];

I think the issue is that both the Python wrapper and the Qt wrapper will apply.

Therefore you should add
```
  dontWrapQtApps = true;

  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```
to make sure it is only wrapped once.
