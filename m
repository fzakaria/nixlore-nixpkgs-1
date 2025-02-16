From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sun, 16 Feb 2025 18:08:29 +0000
Message-ID: <382608.rc1957382150@nixpkgs.nixlore.dev>
In-Reply-To: <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r1957382150
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  build-system = [ flit-core ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    httpx
> +    websockets
> +  ];
> +

```suggestion
    nativeCheckInputs = [
      pytestCheckHook
  ];

  pythonImportsCheck = [ "<insert python import here>" ];
  
  passthru.updateScript = nix-update-script { };
```
