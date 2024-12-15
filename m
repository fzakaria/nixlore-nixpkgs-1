From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sun, 15 Dec 2024 20:53:07 +0000
Message-ID: <365428.rc1885857755@nixpkgs.nixlore.dev>
In-Reply-To: <365428.rc1885839675@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev> <365428.rc1885839675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#discussion_r1885857755
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -29,7 +50,7 @@ buildDotnetModule rec {
>    # move dependencies from TechnitiumLibrary to the expected directory
>    preBuild = ''
>      mkdir -p ../TechnitiumLibrary/bin
> -    cp -r ${technitium-dns-server-library}/lib/${technitium-dns-server-library.pname}/* ../TechnitiumLibrary/bin/
> +    cp -r ${technitium-library}/lib/TechnitiumLibrary/* ../TechnitiumLibrary/bin/

the path will be whatever you have as pname for the package in the let binding, this will not change if you keep them in sync (you probably wouldn't change this ever, realisticly) but in the spirit of keeping it DRY I would reference that here instead of writing it again. the target path in the server program needs the library path to match whatever the builddotnetmodule sets it to and that will set it to the pname. so this does not depend on what the original author named it. you can try this out by changing the pname but not the reference here.
