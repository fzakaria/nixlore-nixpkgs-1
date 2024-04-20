From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpwatch: init at 3.6
Date: Sat, 20 Apr 2024 08:35:09 +0000
Message-ID: <293208.rc1573209334@nixpkgs.nixlore.dev>
In-Reply-To: <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
References: <293208@nixpkgs.nixlore.dev> <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293208#discussion_r1573209334
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arpwatch/package.nix b/pkgs/by-name/ar/arpwatch/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  preInstall = ''
> +    install -d -m 0755 $out/bin
> +    install -d -m 0755 $out/etc/rc.d
> +    install -d -m 0755 $out/share/man/man8
> +  '';
> +
> +  configureFlags = [ "--sbindir=${placeholder "out"}/bin" ];

The resulting `/nix/store/9c5cvz3pz8fpcnh11ny2k2r2w8a3v1qb-arpwatch-3.6/etc/rc.d/arpwatch` file seems to reference two directories that don't exist:
- `/nix/store/9c5cvz3pz8fpcnh11ny2k2r2w8a3v1qb-arpwatch-3.6/sbin` (line 14)
- `/nix/store/9c5cvz3pz8fpcnh11ny2k2r2w8a3v1qb-arpwatch-3.6/arpwatch` (line 17)
