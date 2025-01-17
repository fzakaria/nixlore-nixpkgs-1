From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cockpit parameter services.cockpit.port is not honored anymore
Date: Fri, 17 Jan 2025 22:39:28 +0000
Message-ID: <371245.c2599326226@nixpkgs.nixlore.dev>
In-Reply-To: <371245@nixpkgs.nixlore.dev>
References: <371245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371245#issuecomment-2599326226
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Workaround:
> > > ```
> > >   systemd.sockets.cockpit.listenStreams = [
> > >     ""
> > >     "80"
> > >   ];
> > > ```
> > 
> > 
> > Does it stop listening on 9090 or it listens on both ports?
> 
> With this, it stops listening on 9090 and only listens on 80.

That is what is missing to fix it. Can you make the PR to fix?

I used systemd.packages to bring the units from upstream instead of remaking them in the modules but this was missed and as systemd have a override system I didnt have a idea how to reset the value in runtime.

Maybe I should add a test for this to catch regressions.
