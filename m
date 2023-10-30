From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:28:06 +0000
Message-ID: <262650.rc1376899374@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376265842@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376265842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376899374
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -99,15 +97,20 @@ stdenvNoCC.mkDerivation {
> [...]
> +    install -dm755 "$dest"
> +    bsdtar -xOf "$src" opt/maptool/lib/MapTool.png > "$dest"/${rdnsName}.png
> +
> +    dest=$out/bin
> +    install -dm755 "$dest"
> +    makeWrapper ${jre}/bin/java "$dest"/${binName} \
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \

This package uses hundreds of pre-compiled JARs, many of which contain binary libraries. The only alternative I can think of would be unpacking those JARs, patchelf-ing each library, and then reassembling the JARs, and I really think using `LD_LIBRARY_PATH` is less brittle than that.
