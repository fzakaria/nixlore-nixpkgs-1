From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Fri, 07 Mar 2025 12:40:13 +0000
Message-ID: <387642.rc1984992000@nixpkgs.nixlore.dev>
In-Reply-To: <387642.patch.a6a9bb97250c@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.patch.a6a9bb97250c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r1984992000
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [
>      "--with-dovecot=${dovecot}/lib/dovecot"
> -    "--with-moduledir=$(out)/lib/dovecot"
> +    "--with-moduledir=$(out)/etc/dovecot/modules"

```suggestion
    "--with-moduledir=${placeholder "out"}/etc/dovecot/modules"
```

And others. `$(out)` is not reliable because it may go through `escapeShellArgs`.
