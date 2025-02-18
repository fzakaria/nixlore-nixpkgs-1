From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow-plow: init at 0.1.0
Date: Tue, 18 Feb 2025 18:02:38 +0000
Message-ID: <368273.rc1960254677@nixpkgs.nixlore.dev>
In-Reply-To: <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
References: <368273@nixpkgs.nixlore.dev> <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368273#discussion_r1960254677
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snow-plow/package.nix b/pkgs/by-name/sn/snow-plow/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-8S47yuG0xaKxBE8hVt3C6R7Bes6I/ambRwY0nqMyzfY=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
See #368256
