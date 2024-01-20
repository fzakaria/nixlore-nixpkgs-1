From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac: 2.0.0 -> 2.0.0-unstable-2023-12-29
Date: Sat, 20 Jan 2024 14:16:06 +0000
Message-ID: <277888.rc1460463299@nixpkgs.nixlore.dev>
In-Reply-To: <277888.patch.b47e7bf35c9d@nixpkgs.nixlore.dev>
References: <277888@nixpkgs.nixlore.dev> <277888.patch.b47e7bf35c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277888#discussion_r1460463299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fac/package.nix b/pkgs/by-name/fa/fac/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/fac \
> +      --prefix PATH : ${git}/bin
> +
> +    # Install man page, not installed by default
> +    install -D assets/doc/fac.1 $out/share/man/man1/fac.1

```suggestion
    installManPage assets/doc/fac.1
```

we have a convince wrapper for installing man pages
