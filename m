From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zoho-mail: init at 1.6.5
Date: Wed, 19 Mar 2025 10:58:16 +0000
Message-ID: <381390.rc2003056443@nixpkgs.nixlore.dev>
In-Reply-To: <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev> <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390#discussion_r2003056443
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/
> +    dpkg -x $src $out/bin/
> +    cd $out

```suggestion
    mkdir -p $out/bin/
    dpkg -x $src $out/
    ln -s "$out/opt/Zoho Mail - Desktop/zoho-mail-desktop" $out/bin/zoho-mail-desktop
    mv $out/usr/share $out/
    rmdir $out/usr
    substituteInPlace $out/share/zoho-mail-desktop.desktop \
      --replace-fail 'Exec="/opt/Zoho Mail - Desktop/zoho-mail-desktop" %U' 'Exec=zoho-mail-desktop %U'
```
