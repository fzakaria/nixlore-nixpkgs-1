From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sun, 17 Mar 2024 15:35:47 +0000
Message-ID: <296468.rc1527537074@nixpkgs.nixlore.dev>
In-Reply-To: <296468.rc1527383908@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.rc1527383908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527537074
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -24,17 +27,24 @@ stdenv.mkDerivation rec {
> [...]
> +
>    installFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
>      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)
> +  '' +
> +  lib.optionalString (runtimeLibs != [ ]) ''
> +    wrapProgram $(readlink -f $out/bin/btop) --prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath runtimeLibs}

Yes thanks!
