From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnupg: cannot use ssh keys in rsync because it unsets DISPLAY before calling ssh breaking gpg tty update
Date: Fri, 23 May 2025 21:27:04 +0000
Message-ID: <410226.c2905856612@nixpkgs.nixlore.dev>
In-Reply-To: <410226@nixpkgs.nixlore.dev>
References: <410226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410226#issuecomment-2905856612
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a solution, I think the pinentry design is fundamentally broken: it tries to detach entering the passphrase from where you're requesting the key and this doesn't work in many situations.

There's this issue with graphical pinentry programs depending on DISPLAY, but there's also the problem when they open a window on the display you can't see because you're logged via SSH remotely. Likewise, the curses pinentry can completely break a terminal if it's started by a background job.

What I usually do in this cases is to preset the passphrase, so pinentry won't ever get called.
You can do it with a script like one:
```
passphrase=$(read -sP 'passphrase: ' | hexdump -v -e '/1 "%02X"')
gpg-connect-agent "preset_passphrase $key_id -1 $passphrase" /bye
```
