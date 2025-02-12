From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Wed, 12 Feb 2025 07:45:03 +0000
Message-ID: <381219.rc1952131222@nixpkgs.nixlore.dev>
In-Reply-To: <381219.rc1951531140@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.rc1951531140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1952131222
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      homepage = "https://xiph.org/flac/";
>      description = "Library and tools for encoding and decoding the FLAC lossless audio file format";
> -    changelog = "https://xiph.org/flac/changelog.html";

xiph domain may carry more weight, but like that, this will be the changelog for version 1.5.0:
https://xiph.org/flac/changelog.html
when it could have been:
https://github.com/xiph/flac/releases/tag/1.5.0

meanwhile, this could have been the changelog for version 1.3.3:
https://github.com/xiph/flac/releases/tag/1.3.3
but it's this:
https://xiph.org/flac/changelog.html (have fun scrolling)

if I haven't changed your mind, I will revert it
