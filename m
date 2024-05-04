From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `su` does not work in`nixos-enter`: Authentication service cannot retrieve authentication info
Date: Sat, 04 May 2024 15:16:03 +0000
Message-ID: <308285.c2094254674@nixpkgs.nixlore.dev>
In-Reply-To: <308285@nixpkgs.nixlore.dev>
References: <308285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308285#issuecomment-2094254674
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does sudo have to do with it though? On my config, I have sudo disabled and doas enabled instead and it still happens. It's about su

It doesn't have anything to do with sudo (except PAM), I was replying to that specific comment ("and I can't rebuild my system due to this bug.").

I see the same error with `sudo` in a nixos-enter, and I also couldn't rebuild my system until I did `export SUDO_USER=` since nixos-rebuild uses `sudo` as long as you have a non-empty SUDO_USER.
