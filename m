From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 09 May 2025 08:48:14 +0000
Message-ID: <403645.c2865708835@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#issuecomment-2865708835
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So now I do question how much #346886 is actually about "recovering from backup" or about "ensure style options". Hmm....

Oh yes, I do think this issue in particular is another instance of brokenness because of ensureUsers (I think I cited it as symptom of solving the entire problem-space with ad-hoc shell scripting, amongst others) given a potential fix is to remove that from the config after an initial deploy (this makes literally no difference and WAL restoration will work).

> My primary motivation is indeed #346886 (comment). And I think the split into postgresql.service + postgresql.target + a service waiting for the server to be through recovery is the best thing we can do there. So even if we remove all of the ensure options, I would still want to keep the -setup, even if it's renamed -wait-for-read-write or so. I don't think we can work around the fact that PostgreSQL reports "ready" when the server is read-only in any other way.
>
> So dealing with the ensure options here is just a side-effect, really.

But this is a valid issue nonetheless and I'm afraid I neglected that aspect a bit too much, sorry.

I quickly skimmed over the `sd_notify` manpage and while this can send arbitrary status messages I don't see how other services should easily consume then (_maybe_ with a dependency on systemd, but that's a bit much to ask).

So this is actually a reasonable solution given we now have
* wait for postgresql.service = the service is up, but not necessarily read-write
* postgresql.target = the service is read-write

This requires documentation though.

> I'm hoping you'll reconsider the latter (-setup.service split) with my above reasoning.

Yes, I do. Given this fixes a relevant issue despite the involvement of ensureUsers etc..

> I am very curious about this. I have thought a lot about state management with Nix as well and am looking forward to what you come up with :)

I plan to write something up on e.g. Discourse when the university stuff is finished because I'd like to see progress on this end.
If you're too curious, you also know how to contact me ;-)

---

Anyways, for merging I see the following todos:

* [x] document the difference between `postgresql.service` & `postgresql.target` in the manual.
* [x] put this into the release notes, preferably at a prominent place
* [x] I'll try to re-check the BindsTo part because while I do trust your testing, this line is pretty suspicious to me. E.g., sometimes systemd breaks up the cycle by itself and only logs about it, but continues doing things.
