From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Fri, 04 Oct 2024 09:47:01 +0000
Message-ID: <346277.rc1787462502@nixpkgs.nixlore.dev>
In-Reply-To: <346277.rc1787095758@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev> <346277.rc1787095758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#discussion_r1787462502
X-GitHub-Login: getchoo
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

I believe you're misunderstanding some things here. From the "Vendoring dependencies" [section](https://nixos.org/manual/nixpkgs/unstable/#vendoring-of-dependencies) of the Rust reference:

> If the Cargo.lock file includes git dependencies, then their output hashes need to be specified since they are not available through the lock file.

We can't use `fetchCargoTarball`/`cargoHash` to do this at all
