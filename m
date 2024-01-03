From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 06:33:44 +0000
Message-ID: <277221.c1874907068@nixpkgs.nixlore.dev>
In-Reply-To: <277221@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#issuecomment-1874907068
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

> I am not sure how gtk2 is realted to tty/curses.

The `gtk2` pinentry flavor is the only one that will correctly prompt in the terminal if necessary, or graphically if available. e.g. If I SSH into my machine, I can still use `gpg` with the `gtk2` pinentry flavor, because it will put the prompt in the terminal. Meanwhile, it will still give a graphical prompt if I'm using it from the desktop environment. Other graphical pinentry flavors will *always* put up the graphical prompt on the desktop, even if you're logged in remotely with SSH.
