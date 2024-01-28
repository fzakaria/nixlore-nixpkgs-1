From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 28 Jan 2024 19:50:02 +0000
Message-ID: <263404.rc1468927219@nixpkgs.nixlore.dev>
In-Reply-To: <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev> <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r1468927219
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      --bash $completions/firefoxpwa.bash \
> +      --fish $completions/firefoxpwa.fish \
> +      --zsh $completions/_firefoxpwa
> +
> +    # UserChrome
> +    mkdir -p $out/share/firefoxpwa/userchrome/
> +    cp -r userchrome/* "$out/share/firefoxpwa/userchrome"
> +

```suggestion

# AppStream Metadata
install -Dm644 packages/appstream/si.filips.FirefoxPWA.metainfo.xml $out/share/metainfo/si.filips.FirefoxPWA.metainfo.xml
install -Dm644 packages/appstream/si.filips.FirefoxPWA.svg $out/share/icons/hicolor/scalable/apps/si.filips.FirefoxPWA.svg

```

I've added AppStream metadata/metainfo for the project. I think they are currently not used in Nix, but they might be useful in case support for Nix is added to GNOME Software and KDE Discover in the future.
