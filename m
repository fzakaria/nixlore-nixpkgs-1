From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix darwin build, produce a valid macOS Application bundle
Date: Tue, 24 Jun 2025 04:47:40 +0000
Message-ID: <419449.rc2162951494@nixpkgs.nixlore.dev>
In-Reply-To: <419449.patch.c50af17f7852@nixpkgs.nixlore.dev>
References: <419449@nixpkgs.nixlore.dev> <419449.patch.c50af17f7852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419449#discussion_r2162951494
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -119,7 +118,11 @@ rustPlatform.buildRustPackage rec {
>        cp -r assets/macos/WezTerm.app "$OUT_APP"
>        rm $OUT_APP/*.dylib
>        cp -r assets/shell-integration/* "$OUT_APP"
> -      ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
> +      # macOS will only recognize our application bundle

```suggestion
      # https://github.com/wezterm/wezterm/pull/6886
      # macOS will only recognize our application bundle
```
