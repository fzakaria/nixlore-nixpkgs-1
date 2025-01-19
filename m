From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sun, 19 Jan 2025 18:24:47 +0000
Message-ID: <374613.c2600970634@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2600970634
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/nix/store/ywc32gvil66j8alghcfvjdahszmmv38x-vte-0.78.2/etc/profile.d/vte.sh` sourced just before guards by doing:

```
[...]
# Not bash or zsh?
[ -n "${BASH_VERSION:-}" -o -n "${ZSH_VERSION:-}" ] || return 0

# Not an interactive shell?
[[ $- == *i* ]] || return 0

# Not running under vte?
[ "${VTE_VERSION:-0}" -ge 3405 ] || return 0

# TERM not supported?
case "$TERM" in
    xterm*|vte*|gnome*) :;;
    *) return 0 ;;
esac
[...]
```

I think something similar needs to be done for the foot integration.

I'll try my hands at a PR using @cything 's solution to query the tertiary DA. Weirdly this doesn't work on a Debian machine I accidentally tried it on first, which isn't an issue for the problem at hand but gives me something to investigate next 😅
