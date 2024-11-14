From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Thu, 14 Nov 2024 07:26:48 +0000
Message-ID: <354164.rc1841690337@nixpkgs.nixlore.dev>
In-Reply-To: <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1841690337
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  preBuild = ''
> +    go generate ./...
> +  '';
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    $out/bin/cunicu docs --with-frontmatter
> +    installManpage ./docs/usage/man/*.1

```suggestion
    installManPage ./docs/usage/man/*.1
```
