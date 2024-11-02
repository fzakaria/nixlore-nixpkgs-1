From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sat, 02 Nov 2024 08:50:36 +0000
Message-ID: <267064.rc1826528888@nixpkgs.nixlore.dev>
In-Reply-To: <267064.patch.ae165c04aeeb@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.patch.ae165c04aeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1826528888
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  patches = [
> +    ./genassets.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace frontends/qt/resources/linux/usr/share/applications/bitbox.desktop \
> +        --replace-fail 'Exec=BitBox %u' 'Exec=bitbox %u'
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace frontends/qt/resources/linux/usr/share/applications/bitbox.desktop \
      --replace-fail 'Exec=BitBox %u' 'Exec=bitbox %u'
    substituteInPlace frontends/qt/genassets.sh \
      --replace-fail '/usr/bin/find' 'find'
    
    patchShebangs --build frontends/qt/genassets.sh
  '';
```
