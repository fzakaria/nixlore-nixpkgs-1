From: "lovelymono" <lovelymono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added bevy skein package declaration file
Date: Sat, 05 Apr 2025 09:04:11 +0000
Message-ID: <396259.rc2029818338@nixpkgs.nixlore.dev>
In-Reply-To: <396259.patch.a04697311df2@nixpkgs.nixlore.dev>
References: <396259@nixpkgs.nixlore.dev> <396259.patch.a04697311df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396259#discussion_r2029818338
X-GitHub-Login: lovelymono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";
> +    outputHashes = {
> +      # You'll need to add output hashes for any git dependencies here
> +    };
> +  };

This probably should use `cargoHash` and `useFetchCargoVendor` instead?

<https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#buildrustpackage-compiling-rust-applications-with-cargo-compiling-rust-applications-with-cargo>
