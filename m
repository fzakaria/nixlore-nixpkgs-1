From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 14:54:42 +0000
Message-ID: <294622.rc1518874235@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518874235
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp -R help $out/usr/share/xephem/
> +    cp -R lo $out/usr/share/xephem/
> +    mkdir $out/etc
> +    echo "XEphem.ShareDir: $out/usr/share/xephem" > $out/etc/XEphem
> +    installManPage xephem.1
> +
> +    mkdir $out/usr/share/icons
> +    cp XEphem.png $out/usr/share/icons/

```suggestion
    install -Dm644 XEphem.png -t $out/share/icons
```
