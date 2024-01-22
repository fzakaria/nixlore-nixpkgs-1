From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Mon, 22 Jan 2024 09:30:25 +0000
Message-ID: <279426.c1903587087@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1903587087
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @a-n-n-a-l-e-e @tobalr, etc.
> > > > Is it good enough for this to be merged?
> > > 
> > > 
> > > I don't think the start script is ready. it is hiding the output of commands. `insight start` or `insight start --help` do not behave as expected, eg: no output. and it is non-obvious what the wrapper script is doing as it is not available easily when i try to `cat ./result/bin/insight`. I'd rather see no wrapper script. perhaps, the most is if using `start` without the `--no-daemon` flag print a warning to stderr.
> > 
> > 
> > Okay, fair enough. If you would like to suggest a fix, feel free to do so. I will take a stab during the weekend again.
> > As it stands, the master branch code is completely broken though, that's why I was pushing for a fix asap.
> 
> how about deleting lines 115 - 131 and just do `$run_insync "$@"` for now?

Maybe I didn't comment clearly, it was done as a workaround that without it the insync doesn't work properly, causing the "/etc/mtab" weird error (see #282841). 

I really don't know why it happens, since Insync is a blackbox 3rd binary that is super annoying to debug.
