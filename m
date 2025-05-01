From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Thu, 01 May 2025 06:25:48 +0000
Message-ID: <393262.rc2069897593@nixpkgs.nixlore.dev>
In-Reply-To: <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2069897593
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +        --replace-fail "Exec=zenmap %F" \
> +                      "Exec=$out/bin/zenmap %F"
> +    install -Dm 644 "install_scripts/unix/zenmap-root.desktop" -t "$out/share/applications/"
> +    substituteInPlace "$out/share/applications/zenmap-root.desktop" \
> +        --replace-fail "TryExec=su-to-zenmap.sh" \
> +                      "TryExec=$out/bin/su-to-zenmap.sh" \
> +        --replace-fail "Exec=su-to-zenmap.sh %F" \
> +                      "Exec=$out/bin/su-to-zenmap.sh %F"

```suggestion
    install -Dm 644 "install_scripts/unix/zenmap-root.desktop" -t "$out/share/applications/"
```
#308324
