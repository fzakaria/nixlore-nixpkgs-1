From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal-bin: init at 1.0.223
Date: Sun, 01 Jun 2025 08:04:39 +0000
Message-ID: <408724.rc2118859397@nixpkgs.nixlore.dev>
In-Reply-To: <408724.rc2110406591@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev> <408724.rc2110406591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724#discussion_r2118859397
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal-bin/package.nix b/pkgs/by-name/ta/tabby-terminal-bin/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    # Add desktop convencience stuff
> +    install -Dm444 ${appimageContents}/tabby.desktop -t $out/share/applications
> +    install -Dm444 ${appimageContents}/tabby.png -t $out/share/pixmaps
> +    mv $out/bin/${pname} $out/bin/tabby
> +    substituteInPlace $out/share/applications/tabby.desktop \
> +      --replace 'Exec=AppRun' "Exec=$out/bin/tabby --"

Thanks for suggestions!

> Also, why was `-- `required here?

It was reserved for convenience to correctly pass through specific arguments (like `--ozone-platform=wayland`) to electron-based apps. But you are right, there is no need to keep it, though, it actually works without `--`.
