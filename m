From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnome2: partially fix cross-compilation
Date: Thu, 09 Nov 2023 02:30:46 +0000
Message-ID: <266297.c1803067488@nixpkgs.nixlore.dev>
In-Reply-To: <266297@nixpkgs.nixlore.dev>
References: <266297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266297#issuecomment-1803067488
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useful zsh fun

```zsh
function nixBuildAttrSet {
    nix run "github:nix-community/nix-eval-jobs" -- --flake ".#legacyPackages.x86_64-linux.$@" --impure --force-recurse  \
        | jq --raw-output '.drvPath | select(. != null) | . + "^*"' \
        | nix build --stdin --keep-going --no-link --max-jobs 5 --cores 15
}
```

then I just `nixBuildAttrSet "pkgsCross.aarch64-multiplatform.gnome2"`
