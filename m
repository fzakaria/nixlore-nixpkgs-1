From: "Lite5h4dow" <Lite5h4dow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 16:18:37 +0000
Message-ID: <390235.rc2010508638@nixpkgs.nixlore.dev>
In-Reply-To: <390235.rc2010500681@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev> <390235.rc2010500681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#discussion_r2010508638
X-GitHub-Login: Lite5h4dow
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

resolved now, thanks for the catch @bengsparks ! didnt even think to rebuild. just assumed the hash hadnt changed.
