From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sun, 29 Sep 2024 10:31:40 +0000
Message-ID: <345071.rc1780010009@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779491979@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779491979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1780010009
X-GitHub-Login: damccull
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

> > Can you add a comment why these dependencies are needed?
> 
> These are dependencies the filebot author said are needed for all the features to work and be available.
> 
> I'm kind of new to nix lang so maybe I got things in the wrong places. I mostly have worked with flakes so far and I thought buildInputs is where runtime dependencies go, while nativeBuildInputs is where build and dev dependencies go.
> 
> Why they weren't in the path before I don't know. I might also have this wrong here because I can get zenity to spawn windows when manually in the nix shell but filebot still can't. I thought I was configuring it wrong though. Advice?

Further info on dependencies: p7zip and unrar are used by filebot to unarchive various distributions of media that may be archived, even with nested archives.

Chromaprint provides fpcalc tool, which is used to identify and catalogue music and music videos.
