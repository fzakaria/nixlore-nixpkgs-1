From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Wed, 28 May 2025 07:07:01 +0000
Message-ID: <411653.c2915211185@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2915211185
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative is this patch:

https://bugzilla.mindrot.org/attachment.cgi?id=3875&action=diff

Thread copied below:

> I think it's always going to be possible to create some configuration of PAM modules or session runtime behaviour (e.g. opening a gazillion forwardings) that blows over the memlock limit, so if I were in your shoes of having to pick a build configuration for everyone, then I'd have it apply only to the listener.

> (but even then, I bet I could make a giant sshd_config that would exceed the memlock limit for the listener too...)

[patch]

> This is kind of what I mean: --with-linux-memlock-onfault=listener to allow mlock()ing of the listener process only. This at least should guarantee a SSH connection to _start_ when this kcompact thing is causing pressure

(I think it's safer to just default to false and PR this on unstable (possibly) though, since this hasn't hit openssh-portable, though it _is_ by Damien Miller).
