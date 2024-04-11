From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-shear: init at 0.0.24
Date: Thu, 11 Apr 2024 20:31:39 +0000
Message-ID: <303399.rc1561644904@nixpkgs.nixlore.dev>
In-Reply-To: <303399.patch.da9975eb4d2d@nixpkgs.nixlore.dev>
References: <303399@nixpkgs.nixlore.dev> <303399.patch.da9975eb4d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303399#discussion_r1561644904
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoSha256 = "sha256-DQjLW6NtUPERT82zIlrGRk3FffU/EfLBMgAeFfFdDxE=";
> +
> +  meta = with lib; {
> +    description = "Detect and remove unused dependencies from Cargo.toml";
> +    mainProgram = "cargo-shear";
> +    homepage = "https://github.com/Boshen/cargo-shear";
> +    changelog = "https://github.com/Boshen/cargo-shear/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Boshen/cargo-shear/blob/${src.rev}/CHANGELOG.md";
```

using src.rev here instead will make sure the changelog url doesn't break if someone updates this package in the future to use the `-unstable-YYYY-MM-DD` version format, and specifies a specific commit instead of a tag.
