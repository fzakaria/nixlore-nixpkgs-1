From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Mon, 30 Sep 2024 02:03:59 +0000
Message-ID: <345071.rc1780317628@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779491979@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779491979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1780317628
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -63,9 +70,25 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license' \
>        --replace '-jar "$FILEBOT_HOME/jar/filebot.jar"' '-Dcom.googlecode.lanterna.terminal.UnixTerminal.sttyCommand=${coreutils}/bin/stty -jar "$FILEBOT_HOME/jar/filebot.jar"'
>      wrapProgram $out/opt/filebot.sh \
> -      --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          chromaprint

Ah, you'd need to add basic utilities such as coreutils to the path of course. My intention with unsetting path was to ensure none of its runtime dependencies were missed by them already existing in your system-wide path.

Coreutils can be assumed to be present though, so you'll need to add them to your test PATH like i.e. `PATH=$(nix-build --no-out-link '<nixpkgs>' -A coreutils)/bin ./result/bin/program`
