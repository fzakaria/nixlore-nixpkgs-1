From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.aria2p: enable tui by default; mark broken on darwin
Date: Wed, 25 Jun 2025 17:37:47 +0000
Message-ID: <419979.rc2167268834@nixpkgs.nixlore.dev>
In-Reply-To: <419979.patch.bf049492518a@nixpkgs.nixlore.dev>
References: <419979@nixpkgs.nixlore.dev> <419979.patch.bf049492518a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419979#discussion_r2167268834
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -86,5 +87,6 @@ buildPythonPackage rec {
>      mainProgram = "aria2p";
>      license = licenses.isc;
>      maintainers = with maintainers; [ koral ];
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = [
      lib.systems.inspect.patterns.isDarwin
    ];
```
