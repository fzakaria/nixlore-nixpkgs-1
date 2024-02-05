From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Mon, 05 Feb 2024 06:32:19 +0000
Message-ID: <286380.rc1477722662@nixpkgs.nixlore.dev>
In-Reply-To: <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1477722662
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,50 +1,63 @@
> [...]
> -      desktopName = "ATLauncher";
> -      exec = "atlauncher";
> -      icon = "atlauncher";
> -      name = "atlauncher";
> -    })
> -  ];
> +  postInstall = ''
> +    install -D -m 644 ${src-meta-dir}/atlauncher.svg $out/share/icons/hicolor/scalable/apps/atlauncher.svg

```suggestion
    install -Dm644 ${packagingDir}/atlauncher.svg $out/share/icons/hicolor/scalable/apps/atlauncher.svg
```
