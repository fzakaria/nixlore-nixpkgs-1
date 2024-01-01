From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Mon, 01 Jan 2024 21:55:54 +0000
Message-ID: <269182.rc1439089480@nixpkgs.nixlore.dev>
In-Reply-To: <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev> <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#discussion_r1439089480
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    mv target/release/bundle/deb/*/data/usr/ $out
> +  '';
> +
> +  postInstall = ''
> +    install -DT backend/bin/app/icons/512x512.png $out/share/icons/hicolor/512x512/apps/kiwi-talk.png
> +    install -DT backend/bin/app/icons/256x256.png $out/share/icons/hicolor/256x256/apps/kiwi-talk.png
> +    install -DT backend/bin/app/icons/128x128.png $out/share/icons/hicolor/128x128/apps/kiwi-talk.png
> +    install -DT backend/bin/app/icons/32x32.png $out/share/icons/hicolor/32x32/apps/kiwi-talk.png

```suggestion
    install -Dm644 -T backend/bin/app/icons/512x512.png $out/share/icons/hicolor/512x512/apps/kiwi-talk.png
    install -Dm644 -T backend/bin/app/icons/256x256.png $out/share/icons/hicolor/256x256/apps/kiwi-talk.png
    install -Dm644 -T backend/bin/app/icons/128x128.png $out/share/icons/hicolor/128x128/apps/kiwi-talk.png
    install -Dm644 -T backend/bin/app/icons/32x32.png $out/share/icons/hicolor/32x32/apps/kiwi-talk.png
```
