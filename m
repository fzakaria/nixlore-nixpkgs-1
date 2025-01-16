From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Thu, 16 Jan 2025 12:50:27 +0000
Message-ID: <372249.rc1918454404@nixpkgs.nixlore.dev>
In-Reply-To: <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1918454404
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  buildAndTestSubdir = cargoRoot;
> +
> +  postPatch = ''
> +    substituteInPlace $cargoRoot/Cargo.toml \
> +      --replace-fail '"devtools"' '"devtools", "rustls-tls"'
> +    substituteInPlace $cargoRoot/tauri.conf.json \
> +      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'

```suggestion
      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'

    oldHash=$(sha256sum $cargoDepsCopy/tauri-plugin-deep-link/src/lib.rs | cut -d " " -f 1)
    substituteInPlace $cargoDepsCopy/tauri-plugin-deep-link/src/lib.rs \
      --replace-fail 'Command::new("update-desktop-database")' 'Command::new("${desktop-file-utils}/bin/update-desktop-database")' \
      --replace-fail 'Command::new("xdg-mime")' 'Command::new("${xdg-utils}/bin/xdg-mime")'
    substituteInPlace $cargoDepsCopy/tauri-plugin-deep-link/.cargo-checksum.json \
      --replace-fail $oldHash $(sha256sum $cargoDepsCopy/tauri-plugin-deep-link/src/lib.rs | cut -d " " -f 1)
```

I prefer to patch the code directly. :)
