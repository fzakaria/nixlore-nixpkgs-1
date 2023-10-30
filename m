From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 13:56:30 +0000
Message-ID: <262650.rc1376265525@nixpkgs.nixlore.dev>
In-Reply-To: <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376265525
X-GitHub-Login: SuperSandro2000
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

The code would be easier to understand if we didn't variablize dest
