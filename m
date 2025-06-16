From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biplanes-revival: init at 1.2.1
Date: Mon, 16 Jun 2025 03:59:41 +0000
Message-ID: <416836.rc2149001765@nixpkgs.nixlore.dev>
In-Reply-To: <416836.patch.6234470acaa8@nixpkgs.nixlore.dev>
References: <416836@nixpkgs.nixlore.dev> <416836.patch.6234470acaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416836#discussion_r2149001765
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biplanes-revival/package.nix b/pkgs/by-name/bi/biplanes-revival/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    SDL2_mixer
> +  ];
> +
> +  strictDeps = true;
> +
> +  postInstall = ''
> +    id="org.regular_dev.biplanes_revival"
> +    install -Dm644 $src/flatpak-data/$id.desktop $out/share/applications

```suggestion
    install -Dm644 $src/flatpak-data/$id.desktop -t $out/share/applications
```

Have you checked outpath? Will it be installed to `$out/share/applications` as a file?

Same below
