From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulloak: 0.5.4 -> 0.6.1
Date: Sat, 06 Jan 2024 14:00:58 +0000
Message-ID: <278659.rc1443770267@nixpkgs.nixlore.dev>
In-Reply-To: <278659.rc1442567108@nixpkgs.nixlore.dev>
References: <278659@nixpkgs.nixlore.dev> <278659.rc1442567108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278659#discussion_r1443770267
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulloak/package.nix b/pkgs/by-name/bu/bulloak/package.nix
> @@ -1,24 +1,52 @@
> [...]
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/nikitastupin/solc/blob/923ab4b852fadc00ffe87bb76fff21d0613bd280/linux/aarch64/list.json";
> +      hash = "sha256-bqLP2XIEX8xi/6gO1guUdh7WuAf+aAvNP3arw1uhUh8=";
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/alloy-rs/solc-builds/raw/260964c1fcae2502c0139070bdc5c83eb7036a68/macosx/aarch64/list.json";
> +      hash = "sha256-xrtb3deMDAuDIjzN1pxm5NyW5NW5OyoOHTFsYyWJCYY=";

As you can see in the [source code](https://github.com/alloy-rs/svm-rs/blob/8b10d779cb113e0612c66817c0660c2118f42a5f/crates/svm-rs/src/releases.rs) for `svm-rs`, those are the same links I used here (except I pulled from the official solc repo instead of public cdn, since binaries.soliditylang.org is not versioned). The derivation matches the default build behavior. (I notice now that I should have used the raw.githubusercontent.com URLs, will force push in a sec)
