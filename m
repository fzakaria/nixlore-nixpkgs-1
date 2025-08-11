From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fullmoon: init at 1.0.2 && doge: 3.8.0 -> 3.9.0
Date: Mon, 11 Aug 2025 20:40:33 +0000
Message-ID: <397494.rc2267973598@nixpkgs.nixlore.dev>
In-Reply-To: <397494.patch.d5218e5eb2b0@nixpkgs.nixlore.dev>
References: <397494@nixpkgs.nixlore.dev> <397494.patch.d5218e5eb2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397494#discussion_r2267973598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fullmoon/default.nix b/pkgs/development/python-modules/fullmoon/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-WVz0na1v83dRpV2bZZnR7L4gDm2KwRP66h6xH24Xv4Y=";
> +  };
> +
> +  build-system = [ setuptools ];
> +

https://github.com/jr-k/python-fullmoon/blob/master/example.py

```suggestion
  checkPhase = ''
    runHook preCheck
    python example.py
    runHook postCheck
  '';
```
