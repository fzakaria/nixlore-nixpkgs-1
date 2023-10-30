From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:26:08 +0000
Message-ID: <262650.rc1376898436@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376262683@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376262683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376898436
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -99,15 +97,20 @@ stdenvNoCC.mkDerivation {
> [...]
> +    install -dm755 "$dest"
> +    makeWrapper ${jre}/bin/java "$dest"/${binName} \
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \
> +      --add-flags "${lib.concatStringsSep " " jvmArgs} net.rptools.maptool.client.LaunchInstructions"
>  
>      runHook postInstall
>    '';

I don't know what line this comment is meant to refer to, but please note that `src.url` points to a single release artifact, not the entire repository like it would if this used `fetchFromGitHub` or something.
