From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Fri, 07 Mar 2025 23:05:04 +0000
Message-ID: <386768.rc1985826274@nixpkgs.nixlore.dev>
In-Reply-To: <386768.rc1979494536@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.rc1979494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1985826274
X-GitHub-Login: Defelo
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

Yeah, I agree that removing functionality without telling the user is not optimal. However if only one small part of the program needs an unfree package, I think we should somehow allow users who don't need this to build this package without any unfree dependencies. We don't necessarily have to remove the rar extractor entirely for that, especially since it is easy to provide your own unrar binary at runtime. Could you explain what's wrong with the original approach of simply not including unrar in the wrapper if not explicitly enabled? When I tested this earlier everything seemed to work fine. Just when I tried to explicitly extract a rar file I got an error, as expected.
