From: "lzszt" <lzszt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deej: init at 0.9.10
Date: Sat, 23 Mar 2024 10:02:29 +0000
Message-ID: <298188.rc1536607069@nixpkgs.nixlore.dev>
In-Reply-To: <298188.rc1536411162@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev> <298188.rc1536411162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188#discussion_r1536607069
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-X main.buildType=nix-release"
> +    "-s"
> +    "-w"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libappindicator-gtk3 webkitgtk ];
> +

It looks like this should be a `postInstall` not `postInstallHook`, at least that's whats working locally.

```suggestion
postInstall = "mv $out/bin/cmd $out/bin/deej";
```
