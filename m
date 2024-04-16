From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video,decklink: 12.5a15 -> 12.9a3
Date: Tue, 16 Apr 2024 20:24:16 +0000
Message-ID: <304621.rc1567902125@nixpkgs.nixlore.dev>
In-Reply-To: <304621.patch.4be3af3783a7@nixpkgs.nixlore.dev>
References: <304621@nixpkgs.nixlore.dev> <304621.patch.4be3af3783a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304621#discussion_r1567902125
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -17,9 +18,24 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs =  kernel.moduleBuildDependencies;
>  
> +  patches = lib.optionals (lib.versionAtLeast kernel.version "6.8") [
> +    (fetchpatch {
> +      name = "decklink-addMutex.patch";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/01-addMutex.patch?h=decklink&id=132ce45a76e230cbfec4a3daac237ffe9b8a377a";

technically could go stale due to force push but i don't think this is an issue.
