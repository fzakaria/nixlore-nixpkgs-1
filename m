From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: add versionCheckHook
Date: Thu, 05 Dec 2024 10:39:15 +0000
Message-ID: <358956.rc1871135994@nixpkgs.nixlore.dev>
In-Reply-To: <358956.rc1871002548@nixpkgs.nixlore.dev>
References: <358956@nixpkgs.nixlore.dev> <358956.rc1871002548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358956#discussion_r1871135994
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
> @@ -90,6 +101,8 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/warp-svc --prefix PATH : ${lib.makeBinPath [ nftables ]}
>    '';
>  
> +  passthru.tests.version = testers.testVersion { package = cloudflare-warp; };

Thank you for letting me know! I didn't notice this recommendation and the documentation updates f42d4debf076b03f48b24fb59a7a75d0d8c29363 

And thank you for pointing out the bot behavior regarding unfree packages 👍
