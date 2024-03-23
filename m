From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: 2.7.1 -> 2.8
Date: Sat, 23 Mar 2024 13:20:06 +0000
Message-ID: <298236.rc1536632457@nixpkgs.nixlore.dev>
In-Reply-To: <298236.rc1536602019@nixpkgs.nixlore.dev>
References: <298236@nixpkgs.nixlore.dev> <298236.rc1536602019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298236#discussion_r1536632457
X-GitHub-Login: felixsinger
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

Yeah, I still was about to figure that out, if there is any possibility to do that. That's why I've marked the pull request as draft. Sorry for the confusion.

Anyway, do you have an idea on how to do that properly?
