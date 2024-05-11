From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] myks: Init at 3.4.4
Date: Sat, 11 May 2024 12:29:07 +0000
Message-ID: <310785.rc1597440623@nixpkgs.nixlore.dev>
In-Reply-To: <310785.patch.0b85c40042d8@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev> <310785.patch.0b85c40042d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785#discussion_r1597440623
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  CGO_ENABLED = 0;
> +
> +  passthru.tests.version = testers.testVersion { package = myks; };
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

See https://github.com/NixOS/nixpkgs/issues/308283
