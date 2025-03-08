From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Sat, 08 Mar 2025 00:37:16 +0000
Message-ID: <386768.rc1985888221@nixpkgs.nixlore.dev>
In-Reply-To: <386768.rc1979494536@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.rc1979494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1985888221
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,6 +96,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        lz4
> +        lzfse
> +        lzop
> +        sasquatch
> +        srec2bin
> +        gnutar
> +        sleuthkit
> +        unrar

I think it could make results from binwalking less reliable, also not to mention that official installation script explicitly apt gets unrar https://github.com/ReFirmLabs/binwalk/blob/master/dependencies/ubuntu.sh . I just don't think its a good idea to ship something that diverges with how upstream wants it to work. Either way we would be shipping stripped down or broken package, especially without upstream's knowledge. Also if people will encounter bugs with binwalk they might report it to them instead of nixpkgs causing unnecessary burden for binwalk devs.

Idk distros modifying how package works/shipping broken package just does not sit well with me.
