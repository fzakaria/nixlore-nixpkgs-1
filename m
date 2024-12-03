From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 20:03:22 +0000
Message-ID: <330751.c2515440734@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515440734
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree completely that `set +e; ...; set -e` is a bit of an anti-pattern. We should encourage different practices whether this PR persists or not.

However, I introduced this trap handler with partial understanding of stdenv, to address a particular issue: `set -e` cannot be used in the devshell, otherwise the devshell will exit when `runPhase` fails. I think one alternative is to set the errexit (`set -e`) option in a subshell inside of the `runPhase` function, e.g., 

```
...
    (
        set -e
        eval "${!curPhase:-$curPhase}"
    )
    status=$?
...
```

This way, `runPhase` behavior in devshell is consistent with the way [stdenv invokes genericBuild](https://github.com/NixOS/nixpkgs/blob/fdd294bc8fb594b6f9f5978671421f5647a47c65/pkgs/stdenv/generic/make-derivation.nix#L402).
