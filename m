From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix building with useSystemd = false
Date: Tue, 25 Mar 2025 23:00:21 +0000
Message-ID: <393045.rc2013046668@nixpkgs.nixlore.dev>
In-Reply-To: <393045.patch.f55c3eeab57b@nixpkgs.nixlore.dev>
References: <393045@nixpkgs.nixlore.dev> <393045.patch.f55c3eeab57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393045#discussion_r2013046668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
> @@ -172,9 +175,13 @@ stdenv.mkDerivation rec {
>          mv "$DESTDIR/''${!o}" "''${!o}"
>      done
>      mv "$DESTDIR/etc" "$out"
> +    mv "$DESTDIR/usr/lib"/* "$out/lib"

With people merging stuff from r-ryantm without proper review of upstream changes, I am a bit paranoid. I think I would prefer more explicit 

```suggestion
    mkdir "$out/lib"
    mv "$DESTDIR/usr/lib/"{sysusers,tmpfiles}".d" "$out/lib"
```

to reduce the chance of new hardcoded artifact slipping through our fingers. The third one can be set by `-Dsystemdsystemunitdir`.

Or maybe we could convince upstream to add options for the `.d` as well.
