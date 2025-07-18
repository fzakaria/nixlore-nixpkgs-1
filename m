From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Fri, 18 Jul 2025 17:16:33 +0000
Message-ID: <422479.rc2216550141@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2215881078@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2215881078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2216550141
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miraie-ac/default.nix b/pkgs/development/python-modules/miraie-ac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    aiomqtt
> +    aiohttp
> +    certifi
> +  ];

How about instead of skipping `checkPhase` we add a smoke test:


```suggestion
  ];

  pythonImportsCheck = [ "miraie_ac" ];
```
