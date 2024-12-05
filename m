From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: add versionCheckHook
Date: Thu, 05 Dec 2024 09:37:40 +0000
Message-ID: <358956.rc1871002548@nixpkgs.nixlore.dev>
In-Reply-To: <358956.patch.191f38e09634@nixpkgs.nixlore.dev>
References: <358956@nixpkgs.nixlore.dev> <358956.patch.191f38e09634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358956#discussion_r1871002548
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
> @@ -90,6 +101,8 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/warp-svc --prefix PATH : ${lib.makeBinPath [ nftables ]}
>    '';
>  
> +  passthru.tests.version = testers.testVersion { package = cloudflare-warp; };

I'd suggest `versionCheckHook`, as this is not very likely be discovered (since ofborg doesn't run them since it's unfree).
