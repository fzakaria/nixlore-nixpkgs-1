From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Sun, 15 Sep 2024 07:58:53 +0000
Message-ID: <341468.rc1759989411@nixpkgs.nixlore.dev>
In-Reply-To: <341468.patch.2a4a651d79cf@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev> <341468.patch.2a4a651d79cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1759989411
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "USER_LIB_PATH=ignored"
> +
> +    # The Flakepak install just copies things to /app - otherwise wants to do things with XDG
> +    "FLATPAK_ID=fake"
> +  ];
> +
> +  postPatch = ''
> +    sed -i "s|Exec=|Exec=$out/bin/|" linux-release/com.steamgriddb.SGDBoop.desktop

```suggestion
    sed -i "s|Exec=|Exec=$out/bin/|" linux-release/com.steamgriddb.SGDBoop.desktop
    substituteInPlace linux-release/com.steamgriddb.SGDBoop.desktop \
      --replace-fail "Exec=" "Exec=$out/bin/"
```
