From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Mon, 22 Jul 2024 23:28:19 +0000
Message-ID: <329268.c2243978186@nixpkgs.nixlore.dev>
In-Reply-To: <329268@nixpkgs.nixlore.dev>
References: <329268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329268#issuecomment-2243978186
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It suddenly occurred to me that I should check what shell I had configured for the user.

It was `/bin/zsh`, which is zsh 5.9.

```console
$ /bin/zsh --version
zsh 5.9 (x86_64-apple-darwin23.0)

$ /Users/brmay/.nix-profile/bin/zsh --version
zsh 5.9 (aarch64-apple-darwin23.5.0)
```

Yes, that `/bin/zsh` really does print x86_64 on a M2 computer. WTF?

I changed this by adding `/Users/brmay/.nix-profile/bin/zsh` to `/etc/shells` and running `chsh -s /Users/brmay/.nix-profile/bin/zsh`, and now it seems to have fixed the problem. I think. Fingers crossed.

Will close for now.
