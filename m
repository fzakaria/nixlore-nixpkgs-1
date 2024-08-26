From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Mon, 26 Aug 2024 17:11:24 +0000
Message-ID: <337116.rc1731544312@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1730253464@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1730253464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1731544312
X-GitHub-Login: 71rd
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

thank you, i removed it.
that is an artifact from an earlier version thatsome repos from outside crates.io. 
and nixpkgs rust vendor scripts behaved incompatibly to cargo-vendor.
