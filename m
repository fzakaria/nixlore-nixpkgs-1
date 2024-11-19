From: "gustavomedeiross" <gustavomedeiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 19 Nov 2024 14:19:24 +0000
Message-ID: <355486.c2485848443@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2485848443
X-GitHub-Login: gustavomedeiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Interesting, I created a new directory and copied exactly the same flake as yours, but I still get the same issue:

```sh
$ cat flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=5e4fbfb6b3de1aa2872b76d49fafc942626e2add";

  outputs = { self, nixpkgs }:
  {
    devShells.aarch64-darwin.default = nixpkgs.legacyPackages.aarch64-darwin.mkShell { };
  };
}
$ nix develop
$ command -v xcrun
/nix/store/3a99nvsn1jh7h3vklnd8py5jplls9q41-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin/xcrun
$ git --version
error: tool 'git' not found
$ xcrun --find git
error: tool 'git' not found
```

I'll continue investigating why this is happening, thanks for the help so far!
