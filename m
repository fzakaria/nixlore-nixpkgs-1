From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.Libsystem
Date: Fri, 16 Feb 2024 09:20:14 +0000
Message-ID: <288746.c1948021624@nixpkgs.nixlore.dev>
In-Reply-To: <288746@nixpkgs.nixlore.dev>
References: <288746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288746#issuecomment-1948021624
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this issue in a rather weird way.

Notice the first line of the full log is

```log
warning: ignoring untrusted substituter 'https://cache.iog.io', you are not a trusted user.
```

This was because the first line of `.config/nix/nix.conf` contained the following:

```
substituters = https://cache.iog.io
```

After removing this line, running `nix-shell -p nix-info --run "nix-info -m"` again fetched everything from the cache instead of trying to build it.
