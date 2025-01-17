From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Fri, 17 Jan 2025 19:54:27 +0000
Message-ID: <374613.c2599092203@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2599092203
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The content of [nixos/modules/programs/foot/bashrc](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/foot/bashrc) needs to be guarded to ensure it only applies to foot terminals.

Based on the `TERMINFO` section of the foot manpage, I thought the following would work:
```
if [ "${TERM}" == "foot" ] || [ "${TERM}" == "foot-direct" ]l; then
  [...]
fi
```

but https://codeberg.org/dnkl/foot#programmatically-checking-if-running-in-foot suggests checking device attributes instead as users are free to set different terminfo. I am not familiar with device attributes...
