From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 16:13:58 +0000
Message-ID: <390235.rc2010500681@nixpkgs.nixlore.dev>
In-Reply-To: <390235.patch.23b06f3c70aa@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev> <390235.patch.23b06f3c70aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#discussion_r2010500681
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -19,14 +19,9 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      "rusty_ytdl-0.6.6" = "sha256-htXD8v9Yd7S0iLjP6iZu94tP5KO5vbmkdUybqA7OtlU=";
> -      "symphonia-0.5.4" = "sha256-uf0BbpqtlpZhsnV7Cm8egxjb/fXSINsOANTjDUQ4U9M=";
> -    };
> -  };
> -  postPatch = "cp ${./Cargo.lock} Cargo.lock";
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-5rHJ/ilARC/+9QieaLNHO4maXh/z0BDwTX7p7SBTDCc=";

my builds on `{x86_64,aarch64}-linux` fail with:
```
specified: sha256-5rHJ/ilARC/+9QieaLNHO4maXh/z0BDwTX7p7SBTDCc=
   got:    sha256-B4qey0ibBCc0BDObxgE8wR9fIERKF38EMxYPrS73b/I=
```

you'll have to update `cargoHash` to the correct value, merge that commit into the [ytermusic: remove Cargo.lock](https://github.com/NixOS/nixpkgs/pull/390235/commits/4334d82f0ea4f4d0c697ecdfe281c31180167a2a) commit, then push with `git push --force-with-lease`. You can ping me again once you've completed that or have further questions 😄
