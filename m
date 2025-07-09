From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 17:49:32 +0000
Message-ID: <423642.c3053513018@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3053513018
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I feel like we should take the first step towards replacing sudo with run0 for all NixOS hosts.
Well the scope here is to make run0 work, as currently it simply does not out of the box, and you need to copy paste the pam service line into ur config by finding it in an issue thread like this to get it to work. Also replacing sudo would be an RFC i think?

> I personally believe it is pointless to have an option to disable run0. systemd-run is what actually enables privilege escalation and removing it would gut systemd.

It would also be trivial to add the pam service line for systemd-run0 in boot/systemd.nix as was proposed by earlier PRs, but that means run0 is enabled and working by default, which has its own connotations. Making it a separate module gives the end user a yes/no option on wanting run0 working or not. 

> I don't like the idea of shipping any systemd without run0. It feels completely opinionated and unnecessary, since everything that run0 does can be done by systemd-run.

I see it as about the default UI/UX. The same way other imperative systemd commands are patched to show nixos-specific error messages. Also the real opinionated part is systemd not having a meson build flag to turn off that symlink...

There's something to be said about systemd-run "working" by default (having its pam service auto installed) but "run0" not, and not having its pam service auto installed. Run0 seems to have different cultural expectations since it directly guns for sudo, where systemd-run basically does the same thing but as systemd units. There is no resistance to systemd-run being enabled by default, but there is (admittedly even from me) resistance to run0 enabled and working by default. Feels above my pay grade as just a occasional outside contributor...
