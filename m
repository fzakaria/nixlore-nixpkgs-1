From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig is broken
Date: Tue, 27 May 2025 21:51:04 +0000
Message-ID: <411374.c2914217399@nixpkgs.nixlore.dev>
In-Reply-To: <411374@nixpkgs.nixlore.dev>
References: <411374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411374#issuecomment-2914217399
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where `endash` comes from (does not seem to exist in the `xkb-console-keymap.txt`). Let's see if the source for `kbd` spill the details.

I tried to run the reproducer against 2-years old nixpkgs and it still produces the failrues. I suspect the first command is somehow non-hermetic:

```
$ git checkout f655e01c7c0e9519c82c455ae675d3e2d82db9aa
$ nix run -Lf. ckbcomp -- -model pc104 -layout us,il -option terminate:ctrl_alt_bksp -variant '' > xkb-console-keymap.txt && nix shell -Lf. kbd --command loadkeys -b xkb-console-keymap.txt
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
unknown keysym 'endash'
lk_add_key called with bad keycode -1
```
