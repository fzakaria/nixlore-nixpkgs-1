From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Thu, 28 Mar 2024 01:27:21 +0000
Message-ID: <293576.rc1542205034@nixpkgs.nixlore.dev>
In-Reply-To: <293576.rc1542103381@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev> <293576.rc1542103381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#discussion_r1542205034
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -58,18 +59,18 @@ buildGoModule rec {
>    # As Wails calls a compiler, certain apps and libraries need to be made available.
>    postFixup = ''
>      wrapProgram $out/bin/wails \
> -      --prefix PATH : ${lib.makeBinPath [ pkg-config go gcc nodejs ]} \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 webkitgtk ]} \
> +      --prefix PATH : ${lib.makeBinPath [ pkg-config go stdenv.cc nodejs ]} \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath ([ ] ++ lib.optionals stdenv.isLinux [ gtk3 webkitgtk ])}" \

Thanks, @kirillrdy, that's good to know 👍 I've update this PR accordingly.
