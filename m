From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:41:42 +0000
Message-ID: <262650.rc1376906187@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376265525@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376265525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376906187
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -99,15 +97,20 @@ stdenvNoCC.mkDerivation {
> [...]
> -    mkdir -p $out/bin
> -    makeWrapper ${jre}/bin/java $out/bin/${binName} \
> -      "''${gappsWrapperArgs[@]}" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \
> -      --add-flags '${lib.concatStringsSep " " jvmArgs} net.rptools.maptool.client.LaunchInstructions'
> +    dest=$out/${appClasspath}
> +    install -dm755 "$dest"
> +    bsdtar -xf "$src" -C "$dest" --strip-components 4 opt/maptool/lib/app/{'*.jar',readme}

I'd agree if I didn't need to use `dest` twice, once to create it and once to copy things into it. Each time it's defined, it's used only in the following two lines; this really isn't much of a barrier to understanding.
