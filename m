From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Wed, 26 Feb 2025 09:01:57 +0000
Message-ID: <385119.c2684339984@nixpkgs.nixlore.dev>
In-Reply-To: <385119@nixpkgs.nixlore.dev>
References: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119#issuecomment-2684339984
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also with the repro you linked to...

```
❯ git clone https://github.com/z0w13/nixpkgs-tmux-catppuccin-repro/
Cloning into 'nixpkgs-tmux-catppuccin-repro'...
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 4 (delta 0), reused 4 (delta 0), pack-reused 0 (from 0)
Receiving objects: 100% (4/4), done.

❯ cd nixpkgs-tmux-catppuccin-repro/

❯ nix build .#catppuccin -L --rebuild
tmuxplugin-catppuccin> Running phase: unpackPhase
tmuxplugin-catppuccin> unpacking source archive /nix/store/1r3ys3qdi9ii8vbgxvs94lm945zbbh3g-source
tmuxplugin-catppuccin> source root is source
tmuxplugin-catppuccin> Running phase: patchPhase
tmuxplugin-catppuccin> Running phase: updateAutotoolsGnuConfigScriptsPhase
tmuxplugin-catppuccin> Running phase: configurePhase
tmuxplugin-catppuccin> Running phase: buildPhase
tmuxplugin-catppuccin> Running phase: installPhase
tmuxplugin-catppuccin> Running phase: fixupPhase
tmuxplugin-catppuccin> shrinking RPATHs of ELF executables and libraries in /nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2
tmuxplugin-catppuccin> checking for references to /build/ in /nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2...
tmuxplugin-catppuccin> patching script interpreter paths in /nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2
tmuxplugin-catppuccin> /nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2/share/tmux-plugins/catppuccin/.github/scripts/test.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
tmuxplugin-catppuccin> /nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2/share/tmux-plugins/catppuccin/catppuccin.tmux: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
```

I think this might be due to something cached on your local machine - I'll close for now, but please feel free to reopen if this continues to be an issue.
