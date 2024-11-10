From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] niri: 0.1.9 -> 0.1.10
Date: Sun, 10 Nov 2024 19:58:00 +0000
Message-ID: <355047.rc1835770566@nixpkgs.nixlore.dev>
In-Reply-To: <355047.rc1835770405@nixpkgs.nixlore.dev>
References: <355047@nixpkgs.nixlore.dev> <355047.rc1835770405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355047#discussion_r1835770566
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -89,6 +89,10 @@ rustPlatform.buildRustPackage rec {
>      + lib.optionalString withSystemd ''
>        install -Dm0755 resources/niri-session -t $out/bin
>        install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/lib/systemd/user
> +    ''
> +    + lib.optionalString withDinit ''
> +      install -Dm0755 resources/niri-session -t $out/bin

Good point, will do so tomorrow!
