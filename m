From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sun, 07 Jul 2024 03:34:45 +0000
Message-ID: <325074.c2212308104@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2212308104
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a fair point. The question is whether it's worth spending that extra bandwidth in order to keep packages more up-to-date.

Not everyone here lives inside a backbone.

-----

> You misunderstand what a failure looks like. maintainers/scripts/update.nix returns a non-zero exit code for that package, and a PR is not made.

Yes, and we all memorized the error codes emitted by the tool, so that we know if [the original repo changed location](https://gitlab.com/ubports/development/core/lomiri) or [was deleted](https://github.com/samueld/nix-top/), if the tarball was deleted because [upstream does not like version control](http://live555.com/liveMedia/faq.html#no-source-code-repository), if the tool itself is bugged or does not support that specific protocol...

Ah, about unsupported protocols, as far as I remember nix-update does not support oldschool tarballs.

> ...Yes, I guess?

And we at Nixpkgs should be utterly proud of our wonderful reputation of having a subpar documentation.
Congrats.

> I don't get what point you are trying to make here, or how it relates to the broader discussion here.

**About splicing**
Splicing is a huge piece of dark magic that less than five people truly understand.
Splicing is the ground for how cross-compilation works in Nixpkgs, thus affecting the whole repo.
Splicing is just taken for granted.
And _splicing can bite you in inexplicable ways_.

https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383282367

And look, splicing is Nix code, kept inside Nixpkgs.

If we have basically no control for an in-house tool that pervades all Nixpkgs, why should I blindly believe in a tool that is completely external to it that is not even written in the same language?

Just to save less than 35M in a 380M repo, and with the special prize of  slowing down Nixpkgs evaluation even more?

(The part about old code being backed up is not the point - it is about the negligible economy of mere 50 characters per file)

> This directly deals with that same core task by ensuring that the software that is built is more up-to-date.

In a repo with five branches of nv-codec-headers, two or three versions of Nix, eleven GCCs, seven JDKs, seven Clangs...

Yes, up-to-date is everything a package manager is concerned.

> Auto-updates fail.

**All** auto-updates fail if nix-update disappears.

> Nothing bad happens

Not having up-to-date software - a thing you yourself called "the same core task" as cross-compilation support - is not a bad thing? Not being able to build Android apps outside a smartphone is "nothing bad"?

> The worst that can happen is

The worst that can happen is that we became dependent on a piece of code that we can't control.

> but it just might not be tested by r-ryantm due to some bug.

A bug called "not having enough money to run this on an M1 machine" :(
