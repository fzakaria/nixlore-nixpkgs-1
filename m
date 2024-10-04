From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Fri, 04 Oct 2024 04:15:57 +0000
Message-ID: <346277.rc1787095758@nixpkgs.nixlore.dev>
In-Reply-To: <346277.patch.8bcce2b374cb@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev> <346277.patch.8bcce2b374cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#discussion_r1787095758
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -4,39 +4,41 @@
> [...]
> -
> -  cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "schemars_derive-0.8.21" = "sha256-AmxBKZXm2Eb+w8/hLQWTol5f22uP8UqaIh+LVLbS20g=";
> +    };
> +  };

```suggestion
cargoHash = "hash"
```

as this is not really needed as [`buildRustPackage` uses cargoLock to provide a hash](https://github.com/NixOS/nixpkgs/blob/5966581aa04be7eff830b9e1457d56dc70a0b798/pkgs/build-support/rust/build-rust-package/default.nix#L62-L79) instead to make it easier for your self use `cargohash`.
