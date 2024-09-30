From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 30 Sep 2024 13:41:13 +0000
Message-ID: <345140.rc1781158002@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1781158002
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner
> +    mkdir -p $out/share
> +  '';
> +
> +  installPhase =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications

Together with @saghirb we made it work by adding these lines:

```
        mkdir -p $out/Applications
        mkdir -p $out/bin
		cp -r . $out/Applications/Positron.app
		ln -s "$out/Applications/Positron.app/Contents/Resources/app/bin/code" "$out/bin/positron"
```

just as for linux, it seems we need symlink the executable to $out/bin
