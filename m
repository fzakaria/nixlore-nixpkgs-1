From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo zsh` does not inherit `$PATH`
Date: Wed, 21 Jan 2026 05:19:07 +0000
Message-ID: <305385.c3776204802@nixpkgs.nixlore.dev>
In-Reply-To: <305385@nixpkgs.nixlore.dev>
References: <305385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305385#issuecomment-3776204802
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 1 would also fix ZSH scripts. At the moment, any script starting with:

```zsh
#!/usr/bin/env zsh

...
```

...will have it's path reset to the user's environment path.

This wreaks havoc, in, e.g., systemd services, where the path should be inherited from the unit and/or a wrapper script.
