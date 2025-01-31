From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Fri, 31 Jan 2025 10:47:49 +0000
Message-ID: <366007.rc1937036301@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1937036301
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp -R usr/share opt $out/
> +
> +    # fix the path in the desktop file
> +    substituteInPlace \
> +      $out/share/applications/foxglove-studio.desktop \
> +      --replace /opt/ $out/opt/
> +    # symlink the binary to bin/
> +    ln -s "$out/opt/Foxglove_Studio/foxglove-studio" $out/bin/foxglove-studio

```suggestion
    ln -s "$out/opt/Foxglove Studio/foxglove-studio" $out/bin/foxglove-studio
```
