From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: install a desktop file
Date: Sun, 12 Jan 2025 08:14:55 +0000
Message-ID: <358161.rc1912392017@nixpkgs.nixlore.dev>
In-Reply-To: <358161.patch.fce0852e7726@nixpkgs.nixlore.dev>
References: <358161@nixpkgs.nixlore.dev> <358161.patch.fce0852e7726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358161#discussion_r1912392017
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -17,16 +17,17 @@
> [...]
>    pname = "vkquake";
>    version = "1.31.3";
>  
>    src = fetchFromGitHub {
>      owner = "Novum";
>      repo = "vkQuake";
> -    rev = version;
> +    rev = "refs/tags/${finalAttrs.version}";

Can't you just use `tag = finalAttrs.version`?
