From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudachi-rs: 0.6.7 -> 0.6.8; add updateScript
Date: Tue, 23 Jan 2024 11:05:55 +0000
Message-ID: <283178.rc1463104419@nixpkgs.nixlore.dev>
In-Reply-To: <283178.patch.ea1c11224443@nixpkgs.nixlore.dev>
References: <283178@nixpkgs.nixlore.dev> <283178.patch.ea1c11224443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283178#discussion_r1463104419
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudachi-rs/package.nix b/pkgs/by-name/su/sudachi-rs/package.nix
> @@ -4,38 +4,49 @@
> [...]
> +      nix-update sudachi-rs
> +      nix-update --version=skip python3Packages.sudachipy
>      '';
> +    tests = {
> +      # detects an error that sudachidict is not found
> +      cli = runCommand "${pname}-cli-test" { } ''
> +        mkdir $out
> +        echo "高輪ゲートウェイ駅" | ${lib.getExe sudachi-rs} > $out/result

why not `> $out` ?  not asking for a change, just curious
