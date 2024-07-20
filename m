From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Sat, 20 Jul 2024 07:53:34 +0000
Message-ID: <328519.rc1685305140@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1685107400@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1685107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685305140
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-71vzo52vV4VilBnLZxIWDKIY08rfTavMZ57qgi4pip8=";
> +  };
> +
> +  doCheck = true;
> +
> +  subPackages =
> +    [ "cli/cmd/encore" "cli/cmd/git-remote-encore" "cli/cmd/tsbundler-encore" ];

I'd like to propose the following changes contained in [encore-tsparser.patch](https://github.com/user-attachments/files/16319243/encore-tsparser.patch), @luisnquin, which:

* Rename `goEncore` to just `go` (feel free to ignore, it just made more sense to me)
* Passes encore's `version` and `src` to `tsparser.nix` to ensure consistency and avoid code duplication
* Includes `tsparser-Cargo.lock` instead of just `Cargo.lock` to be more specific to which sub-package the Cargo.lock files applies

Unfortunately with these changes I get the following build error:

```
> error: failed to select a version for the requirement `tracing = "^0.1.40"`
> candidate versions found which didn't match: 0.1.37
```

❓ Is this caused by an inconsistency upstream where
[`Cargo.toml` specifies version 0.1.40](https://github.com/encoredev/encore/blob/main/tsparser/Cargo.toml#L49) of `tracing` yet [`Cargo.lock` references version 0.1.37](https://github.com/encoredev/encore/blob/main/tsparser/Cargo.lock#L1595-L1596)?
