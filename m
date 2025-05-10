From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 09:30:21 +0000
Message-ID: <404315.c2868678618@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2868678618
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I hope I'll get to some more testing this afternoon.

Cool, appreciated! I ran a few nixosTests now, and they all seem to pass. hydra and postgresql, but also other tests which should rely on the default behavior. But you better triple check.

> Given that some of the findings were more or less discovered while discussing this change, I think the recommendation on how to write hba rules with maps (i.e. restrict by user not by dbname) should absolutely go into the manual.

I wrote a chapter about local authentication, I think it covers everything. Let me know what you think.

> Perhaps even a short sentence into the release notes?

I couldn't come up with anything, really. To me, it doesn't feel like we're really adding anything here, we're mostly documenting a best-practice that doesn't lead to conflicts. The only thing that is now possible is, that you can add to the `postgres` map easily now... but I don't feel like this is something that should be highlighted. Giving superuser access to the database is not something that downstream users should do just to give access to their apps. So the `postgres` map is really more of a special case, i.e. us following our own guidelines.

And it would feel odd to mention a documentation improvement in the release notes (?). Not sure.

---

~~Docs are still failing CI, but the docs devshell somehow needs to rebuild the world before I can fix this. Will do that later.~~
