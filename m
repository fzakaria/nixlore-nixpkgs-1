From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 16:17:34 +0000
Message-ID: <358115.rc1854210850@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1854209037@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1854209037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854210850
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
> +
> +  dontWrapGApps = true;
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    APP_NAME=qbittorrent${lib.optionalString (!guiSupport) "-nox"}
> +    mkdir -p $out/{Applications,bin}
> +    cp -R $APP_NAME.app $out/Applications

```
$ ls result/
Applications  bin  qbittorrent.app
$ ls result/Applications
qbittorrent.app
```

Duplicated `qbittorrent.app`
