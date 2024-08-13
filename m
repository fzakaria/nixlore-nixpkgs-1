From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: init 1.5.4
Date: Tue, 13 Aug 2024 21:46:14 +0000
Message-ID: <334469.rc1715966012@nixpkgs.nixlore.dev>
In-Reply-To: <334469.patch.96c1637f91e1@nixpkgs.nixlore.dev>
References: <334469@nixpkgs.nixlore.dev> <334469.patch.96c1637f91e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334469#discussion_r1715966012
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-iozjUHdiiP9Wg86W/LGUucd3sLC8gHMcYAbyAHT7WrQ=";
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +
> +  PREFIX = "$(out)";
> +
> +  installFlags = [ "PREFIX=$(out)" ];

Cant this be passed only once as `makeFlagsArray`?
```suggestion
  makeFlagsArray = [
    "PREFIX = ${placeholder "out"}"
  ];
```
