From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opennox{,-hd,-server}: init at 1.9.0-alpha13
Date: Mon, 04 Nov 2024 04:45:30 +0000
Message-ID: <353088.r2412048468@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088#pullrequestreview-2412048468
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the following:

```
postFixup = lib.optional stdenv.hostPlatform.isLinux ''
    wrapProgram $out/bin/${pname} \
      --add-flags "--logs ~/.local/state/opennox/logs" \
      --run "mkdir -p ~/.config/opennox && cd ~/.config/opennox"
  '';
```

When running from the desktop icon, the logs fail to write since the working dir is read only (at least with home manager) and if run on cmd they fill the current directory, so set the log directory.

opennox.yml also is generated in the working directory via command line or $HOME via home manger, so just creating and changing into the config directory keeps it in one spot.

The path to Nox can be set in opennox.yml, or symlink `$HOME/Nox` or `~/.local/share/Nox` and it will find it without touching the config. there's a few other places it scans as well. However the wrapper breaks running the binary via cmd in your install directory so you'd need to run ``opennox -data /your/full/path``

There's a PR to redo the XDG spec but this works for me
