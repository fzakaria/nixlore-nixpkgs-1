From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrading beanhub-cli
Date: Sat, 01 Feb 2025 20:37:50 +0000
Message-ID: <375145.rc1938341601@nixpkgs.nixlore.dev>
In-Reply-To: <375145.rc1936488573@nixpkgs.nixlore.dev>
References: <375145@nixpkgs.nixlore.dev> <375145.rc1936488573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375145#discussion_r1938341601
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -55,12 +71,35 @@ buildPythonPackage rec {
>      rich
>      starlette-wtf
>      uvicorn
> -  ];
> +  ] ++ optional-dependencies.all;

Because beanhub-cli is a command line tool project instead of a library intend for others to import and use. As far as I know, installing optional dependencies with pip is easy as like this

```bash
pip install "beanhub-cli[connect]"
```

But with nix, it's much harder. For example, I can run beanhub-cli with nix easily

```bash
nix-shell -p beanhub-cli
```

I wish there's a way to install the connect dependencies

```bash
nix-shell -p "beanhub-cli[connect]"
```

However, obviously it doesn't work that way for nix.

It's mostly about the user experience. And since most people use beanhub-cli requires the `connect` feature, so we are thinking about making it just the default dependency anyway in the future release.

Hope that makes sense.
