From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:30:24 +0000
Message-ID: <285660.rc1475366778@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475366778
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xppen/default.nix b/pkgs/tools/misc/xppen/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontBuild = true;
> +  dontCheck = true;
> +
> +  unpackPhase = ''
> +        runHook preUnpack
> +        tar xzvf ${src} --strip-components=1
> +        runHook postUnpack
> +  '';

Is this `unpackPhase` set manually because `fetchurl` doesn't recognize the extension? In that case, do you think you might be able to get away with using `fetchzip` and the `extension` flag instead? (the hash might need to be recalculated)

```suggestion
  src = fetchzip {
    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
    hash = "sha256-33B8JjOjsv17uFae3zhGKw40oeD6fHJ1YC9wEVQO7+Q=";
    extension = ".tar.gz";
  };

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [ qt5.full libusb libGL ];

  dontConfigure = true;
  dontBuild = true;
  dontCheck = true;
```
