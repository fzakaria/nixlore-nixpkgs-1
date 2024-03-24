From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 24 Mar 2024 23:25:23 +0000
Message-ID: <291897.rc1536935678@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1536906715@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1536906715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1536935678
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,24 +26,36 @@ stdenv.mkDerivation rec {
> [...]
> +    in
> +    [
> +      "libinstall"
> +      "PREFIX=$(out)"
> +      "CONFIG_JLINK_SPI=${yesNo withJlink}"
> +      "CONFIG_LINUX_GPIO_SPI=${yesNo withGpio}"
> +      "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=${yesNo (!stdenv.isDarwin)}"
> +      "CONFIG_INTERNAL_X86=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"

No x86 internal programmer for x86? This should be `!stdenv.isDarwin && stdenv.isx86_64`
