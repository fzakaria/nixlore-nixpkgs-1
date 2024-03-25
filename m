From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: 2.7.1 -> 2.8
Date: Mon, 25 Mar 2024 09:13:47 +0000
Message-ID: <298236.rc1537255520@nixpkgs.nixlore.dev>
In-Reply-To: <298236.rc1536602019@nixpkgs.nixlore.dev>
References: <298236@nixpkgs.nixlore.dev> <298236.rc1536602019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298236#discussion_r1537255520
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -60,7 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    # mocked ioctl conflicts with the musl one: https://github.com/NixOS/nixpkgs/pull/263768#issuecomment-1782877974
> -  doCheck = !stdenv.hostPlatform.isMusl;
> +  # tests/sysfs is failing, so disable completely.
> +  doCheck = false;

it's like a one-line change, it could even be done with sed/substituteInPlace, probably
