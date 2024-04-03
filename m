From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Wed, 03 Apr 2024 07:52:02 +0000
Message-ID: <300901.rc1549118106@nixpkgs.nixlore.dev>
In-Reply-To: <300901.rc1548570133@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.rc1548570133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1549118106
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,12 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  # needed to prevent collisions between the LICENSE.txt files of
> +  # bambu-studio and orca-sliver.
> +  postInstall = ''
> +    mv $out/LICENSE.txt $out/LICENSE-${finalAttrs.pname}.txt

I like the idea of using `$out/share/doc/`! i will change it this evening once I find time.
Thank you for the input!
