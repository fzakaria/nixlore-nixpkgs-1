From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 122.0.1 -> 123.0; 115.7.0esr -> 115.8.0esr
Date: Tue, 27 Feb 2024 20:38:21 +0000
Message-ID: <289987.c1967549991@nixpkgs.nixlore.dev>
In-Reply-To: <289987@nixpkgs.nixlore.dev>
References: <289987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289987#issuecomment-1967549991
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like we've had something similar before. Is your cursor theme in the nix store or somewhere outside it?

I am using the default X cursor theme, the one that AFAIK is baked into X.

---

I wrote [a little flake to reproduce this](https://gist.github.com/benaryorg/b44dc8a6d9b15ae2ddc54667629f25ec):

```bash
nixos-rebuild build-vm --flake git+https://gist.github.com/benaryorg/b44dc8a6d9b15ae2ddc54667629f25ec#test --no-write-lock-file && ./result/bin/run-nixos-vm && rm nixos.qcow2
```

1. when running this you should be automatically logged into a user account on the XFCE X11 install
1. open up a terminal using the bottom bar
1. run `firefox-good`, and observe how hovering over the language-link of Wikipedia works fine, close firefox and wait until the command exits in the prompt
1. run `firefox-bad`, and observe how hovering over the language-link of Wikipedia doesn't change the cursor, close firefox and wait until the command exits in the prompt
1. shut down the VM using the top-right XFCE menu (labelled "user" here)

If you want to debug some more the flake has the serial console as well as the gettys configured to autologin as root.

---

Since this looks more like an upstream issue to me, considering that none of the dependencies or anything else about NixOS has changed here I think I should direct this towards the upstream Bugzilla since this is a rather.… uhh.… in-depth tech stack that I haven't got the first idea about how to debug it.
Unless anyone else here has some input on this I would go ahead with the upstream report in like 24h or so.

---

While editing this comment I just noticed this also applies to the special cursor symbol for resizing the GitHub comment textbox too, so it's not just the "click this thing" kind of cursor, however it does *not* affect the text cursor.
