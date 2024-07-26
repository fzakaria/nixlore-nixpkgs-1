From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Fri, 26 Jul 2024 03:28:54 +0000
Message-ID: <327891.rc1692442740@nixpkgs.nixlore.dev>
In-Reply-To: <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1692442740
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/lib/systemd/user
> +    install -D -m0755 udev-block-notify $out/bin/udev-block-notify
> +    install -D -m0644 systemd/udev-block-notify.service $out/lib/systemd/user/udev-block-notify.service
> +
> +    install -D -m0644 README.md $out/share/doc/udev-block-notify/README.md
> +    install -D -m0644 README.html $out/share/doc/udev-block-notify/README.html
> +    install -D -m0644 screenshots/usb.png $out/share/doc/udev-block-notify/screenshots/usb.png
> +    install -D -m0644 screenshots/optical.png $out/share/doc/udev-block-notify/screenshots/optical.png

```suggestion
    runHook preInstall

    install -D -m0755 udev-block-notify $out/bin/udev-block-notify
    install -D -m0644 systemd/udev-block-notify.service $out/lib/systemd/user/udev-block-notify.service

    install -D -m0644 README.md $out/share/doc/udev-block-notify/README.md
    install -D -m0644 README.html $out/share/doc/udev-block-notify/README.html
    install -D -m0644 screenshots/usb.png $out/share/doc/udev-block-notify/screenshots/usb.png
    install -D -m0644 screenshots/optical.png $out/share/doc/udev-block-notify/screenshots/optical.png

    runHook postInstall
```
