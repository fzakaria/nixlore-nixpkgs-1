From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 11 Dec 2026 17:54:08 +0000
Message-ID: <597629.c7629606631@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7629606631
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still I don't get how restarting a systemd service (desktop) and /boot beeing borked so much that grub cannot launch are linked

the desktop is running the terminal that is running the grub update. when the desktop is killed the upgrade is also killed in the middle of writing data, so the data is corrupted. it does not happen every time. it also depend on timing. the grub update might finish before the desktop crash

> In my case I did not have any services failed during upgrade, just a borked /boot.

then it's a different cause that has to be analysed. it is very critical that this works. i think otherwise we can close the nixos project. it's the one kind of issue nixos can not fix with a roll back. i don't know if there is any other operating system where you do an update and it fails to boot afterwards (OK, i had that with windows lol)
