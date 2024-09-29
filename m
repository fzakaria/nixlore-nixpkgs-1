From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sun, 29 Sep 2024 03:19:32 +0000
Message-ID: <345071.rc1779895942@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779491979@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779491979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779895942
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

So, I ran `nix build --impure .#filebot` and now have a './result/bin/filebot', but running that command you gave gives me:

```
PATH= ./result/bin/filebot
/nix/store/iawl2rnqvav1ppfh5as59gybya4awi6v-filebot-5.1.5/opt/.filebot.sh-wrapped: line 16: dirname: command not found
/nix/store/iawl2rnqvav1ppfh5as59gybya4awi6v-filebot-5.1.5/opt/.filebot.sh-wrapped: line 33: uname: command not found
/nix/store/iawl2rnqvav1ppfh5as59gybya4awi6v-filebot-5.1.5/opt/.filebot.sh-wrapped: line 33: uname: command not found
Error: Unable to access jarfile /home/david/repos/nixpkgs/pkgs/by-name/fi/filebot/jar/filebot.jar
```

Considering I didn't add anything using dirname or uname that I know of, I must be executing it wrong. How do I do this? And thanks for all the guidance.

It does run fine without clearing the path. I don't know what would cause it to not if I do clear the path. Looks like it doesn't know where the jar files are.
