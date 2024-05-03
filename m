From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Fri, 03 May 2024 12:38:07 +0000
Message-ID: <304951.c2092934618@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2092934618
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There’s a `plugin-classpath.txt` file in the `plugins` directory. It _seems_ the IDE is using that to get a list of the bundled plugins. Adding `rm -f $out/${meta.mainProgram}/plugins/plugin-classpath.txt` before [this line](https://github.com/NixOS/nixpkgs/blob/c88c954f8154cf83b2fc763ffc5c864505156c77/pkgs/applications/editors/jetbrains/plugins/default.nix#L107) appears to fix the problem for me, meaning there’s a fallback mechanism that looks at the directories.
> 
> Looking into this a bit more, the file is generated as [a part of the IDE build](https://github.com/JetBrains/intellij-community/blob/master/platform/build-scripts/src/org/jetbrains/intellij/build/dev/IdeBuilder.kt#L161-L173).

This seems like a good enough solution. Could we apply it for now?
