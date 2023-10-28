From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: pad headers at link time to prevent install_name_tool failure on Darwin
Date: Sat, 28 Oct 2023 04:10:58 +0000
Message-ID: <263833.rc1375161421@nixpkgs.nixlore.dev>
In-Reply-To: <263833.patch.61457f87ae3d@nixpkgs.nixlore.dev>
References: <263833@nixpkgs.nixlore.dev> <263833.patch.61457f87ae3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263833#discussion_r1375161421
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -122,7 +122,9 @@ stdenv.mkDerivation rec {
>    doCheck = false;
>  
>    # don't build/install statically linked bin/gs
> -  buildFlags = [ "so" ];
> +  buildFlags = [ "so" ]
> +    # error: install_name_tool: changing install names or rpaths can't be redone for: [...]libgs.dylib.10 (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
> +    ++ lib.optional stdenv.isDarwin "LDFLAGS=-headerpad_max_install_names";

I wonder if it’s worth conditioning this on `x11support` to possibly avoid so many rebuilds?
