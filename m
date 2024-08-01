From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Thu, 01 Aug 2024 19:30:48 +0000
Message-ID: <331583.c2263816512@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2263816512
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can do the `bisect` in a `nixpkgs` clone and then build at each step with:
```
nix build --override-input nixpkgs ~/Products/nixpkgs \
    --impure .#darwinConfigurations.vulcan.pkgs.emacs29-macport
```
