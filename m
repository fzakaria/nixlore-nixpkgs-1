From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piano-rs: init at 0.2.0
Date: Sun, 10 Nov 2024 12:11:54 +0000
Message-ID: <336405.rc1835677373@nixpkgs.nixlore.dev>
In-Reply-To: <336405.patch.6977c6b6c48e@nixpkgs.nixlore.dev>
References: <336405@nixpkgs.nixlore.dev> <336405.patch.6977c6b6c48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336405#discussion_r1835677373
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piano-rs/package.nix b/pkgs/by-name/pi/piano-rs/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p "$out"/lib
> +    install -Dm644 ${alsa-lib.out}/lib/libasound* "$out"/lib/
> +
> +    cp -r assets "$out"/
> +    wrapProgram "$out"/bin/piano-rs --set ASSETS "$out"/assets

I'd suggest moving this in a sub directory. For example:

```suggestion
    mkdir -p "$out"/share/piano-rs
    cp -r assets "$out"/share/piano-rs
    wrapProgram "$out"/bin/piano-rs \
      --set ASSETS "$out"/share/piano-rs/assets
```
