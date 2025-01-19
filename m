From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sun, 19 Jan 2025 17:52:35 +0000
Message-ID: <374613.c2600959859@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2600959859
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at my `/etc/bashrc`, I see:

```
[...]
# We are not always an interactive shell.
if [ -n "$PS1" ]; then
    # Show current working directory in VTE terminals window title.
# Supports both bash and zsh, requires interactive shell.
. /nix/store/ywc32gvil66j8alghcfvjdahszmmv38x-vte-0.78.2/etc/profile.d/vte.sh


. /nix/store/9vlbw5mi8wlkmnhdf0kqinw1bzficd5c-bashrc # enable shell integration for foot terminal
[...]
```

...so this gets sourced for all interactive shells. I then looked at `/nix/store/9vlbw5mi8wlkmnhdf0kqinw1bzficd5c-bashrc`. It modifies `PS0` without ensuring the terminal is foot.

I do not know if this also applies to the unstable branch.
