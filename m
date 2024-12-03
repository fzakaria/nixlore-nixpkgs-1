From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Tue, 03 Dec 2024 12:58:51 +0000
Message-ID: <355458.rc1867681559@nixpkgs.nixlore.dev>
In-Reply-To: <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1867681559
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [ "-X=utils.version=${version}" ];
> +
> +  postInstall =
> +    "mv $out/bin/ctl $out/bin/conduktor "
> +    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

```suggestion
  postInstall = ''
    mv $out/bin/ctl $out/bin/conduktor
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
