From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser crashes when using bridges
Date: Tue, 27 Aug 2024 10:31:34 +0000
Message-ID: <331851.c2312155025@nixpkgs.nixlore.dev>
In-Reply-To: <331851@nixpkgs.nixlore.dev>
References: <331851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331851#issuecomment-2312155025
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this to https://github.com/NixOS/nixpkgs/pull/307068/commits/80be92660efcdacbaae1afd1d5d46c88968956ee using this little reproducer.

```bash
#!/usr/bin/env bash
nix shell -I nixpkgs=. .#tor-browser -c bash -c '$(''dirname $(which tor-browser)'')/../share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird --help || false'
```

https://github.com/NixOS/nixpkgs/pull/332617 seems to fix this.
