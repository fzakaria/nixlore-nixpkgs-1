From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Mon, 21 Oct 2024 19:26:33 +0000
Message-ID: <348701.c2427541772@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#issuecomment-2427541772
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Sorry in advance if you're not keen on feedback yet, I'm just trying to save time/effort.)

No, this is really useful, as it might prevent lots of extra work.

> However, I might be missing something, but I think systemd hardening of sshd.service will apply to both sshd-itself, and to sshd sessions (i.e. administrators doing a remote login).

Yes, that is an issue. I was expecting to get lots of valid pushback, and expected to have to put the changes behind a hardening flag or the like. This sounds like an excellent reason to do that, which might make the changes useful to people who want specific limitations in place.

In this case, maybe a separate flag for individual/groups of commits would be useful, as in `services.openssh.hardening.allow*` flags (all default `true`). (Using "allow" would avoid the double negative.)
