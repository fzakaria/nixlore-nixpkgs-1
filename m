From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 15:05:16 +0000
Message-ID: <310158.c2118851417@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118851417
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru.updateScript = gitUpdater { url = "https://github.com/kxxt/tracexec"; rev-prefix = "v"; };

@DontEatOreo I used the more generic

```
passthru.updateScript = nix-update-script { };
```

mentioned in the `Tip` of https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript which works for this package and does not copy-pasting the Github URL.

Tested with:

```sh
NIX_PATH=nixpkgs=. nix-shell maintainers/scripts/update.nix --argstr package tracexec
```
