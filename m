From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 21:49:08 +0000
Message-ID: <412863.c2927952779@nixpkgs.nixlore.dev>
In-Reply-To: <412863@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2927952779
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if we were to support the case of using Pyrefly as a library, then we should move the main derivation to `pkgs/development/python-modules` and leave the one inside `pkgs/by-name` as a sort-of alias, like this:

```nix
{
  python3Packages
}:
python3Packages.toPythonApplication python3Packages.pyrefly
```

See [the Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function) for more detailed reasoning as to why we want to do this
