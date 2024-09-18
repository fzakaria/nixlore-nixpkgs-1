From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Wed, 18 Sep 2024 02:25:08 +0000
Message-ID: <342657.c2357365141@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2357365141
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @SigmaSquadron has come up with the most correct solution:

> When we do so in another PR, I'm not exactly sure if `--sudo` is the best replacement. The script itself should probably use Polkit to match systemd's authentication system, and the flag could be a generic `--authenticate-when-needed` (but worded more concisely)

We can try to spawn a `systemd-run` on the target machine (or locally). Then the logic would be:

1. If the `switch` part isn't run by root account, then a password prompt will appear from systemd+polkit.
2. If is run by root, then polkit won't ask a password so everything remains usual.
3. If it's run with `--use-remote-sudo`, then authenticate with sudo and get to 2
