From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 06 Mar 2024 19:45:39 +0000
Message-ID: <291897.rc1515070663@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464633@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1515070663
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -2,12 +2,14 @@
> [...]
> +, libgpiod
>  , libjaylink
>  , libusb1
>  , pciutils
>  , pkg-config
>  , stdenv
> +, with_jlink ? true
> +, with_gpio ? true

Yeah, I don't see an issue here. They allow people configuring the software. As I just wrote in another comment here, I know cases where NixOS and flashprog is used in embedded solutions. Many times flash sizes are small and you are happy about every single byte you can save. These options make it easier for people to customize flashprog to their use cases. I want to keep that.
