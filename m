From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling system.etc.overlay = true throws away everything in /etc like /etc/ssh/known_hosts and /etc/shadow. Locking you out
Date: Thu, 28 Nov 2024 22:16:38 +0000
Message-ID: <319524.c2506807793@nixpkgs.nixlore.dev>
In-Reply-To: <319524@nixpkgs.nixlore.dev>
References: <319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319524#issuecomment-2506807793
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this is because we don't migrate the old `/etc` on switch. This is a nasty deficiency. IDK if we can fix it though

Can I take manual steps to workaround this?  Is there a script that copies all relevant files somewhere, so they get included in the overlay?

I could workaround the loss of `/etc/shadow` by setting `users.extraUsers.*.hashedPasswordFile` (encrypted e.g. with https://github.com/Mic92/sops-nix) and that would generate a new `shadow` file that'll be included in the overlay, right?
