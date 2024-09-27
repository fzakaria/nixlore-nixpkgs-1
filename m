From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Fri, 27 Sep 2024 00:58:45 +0000
Message-ID: <335751.rc1777889775@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742366188@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742366188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1777889775
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installScript =
> +      {
> +        darwin = ''
> +          mv "$tmpDir"/bundle/macos $out/Applications
> +        '';
> +
> +        linux = ''
> +          mv "$tmpDir"/bundle/deb/*/data/usr $out

TL;DR: After revisiting this, it seems we will need to keep it

Tauri's deb bundles output both a packaged .deb and an unpacked version to `$targetDir/bundle/deb`. The basename of both of these is in the format of `<productName>_<version>_<arch>`, with `<arch>` being determined by [this](https://github.com/tauri-apps/tauri/blob/58bab8b35b6e3d4ddcc229920081c878bd7c7fd6/crates/tauri-bundler/src/bundle/linux/debian.rs#L44-L48) match statement internally. We can grab the `productName` from `tauri.conf.json` (which should always be in the current build directory as said before) and figure out the architecture by reimplementing that same match statement; ***however***, we have no consistent way to find the version as that is read from Cargo.toml, which may have it under `package.version` or `workspace.package.version`. The best we could do is attempt to find it in either of these and fail/fallback to a variable if nothing is found, but IMO this is introducing a lot of complication for something that's still quite fragile

We should be fine though, as the only way for multiple directories to be matched here would be if we're building multiple targets, which this hook doesn't support in the first place
