From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 21:23:33 +0000
Message-ID: <345071.rc1779764771@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779491979@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779491979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779764771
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

The review thing doesn't matter, it just bundles your replies for bulk submission. For future reference: You can simply delete the review comments again before submission (ideally copy the text first).
