From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Sun, 25 Aug 2024 06:27:32 +0000
Message-ID: <337116.rc1730253464@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1730253464
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  postFixup = ''
> +    patchelf $out/bin/outfly \
> +    --add-rpath ${lib.makeLibraryPath runtimeInputs}
> +  '';
> +
> +  postPatch = ''
> +    find ../cargo-vendor-dir -name Cargo.toml -exec sed -i 's/^workspace = true//' {} +
> +  '';

is far as i can tell this is unnecessary. (and fails when using `cargoHash`)
