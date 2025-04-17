From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcef: refactor
Date: Thu, 17 Apr 2025 17:24:38 +0000
Message-ID: <397452.c2813608941@nixpkgs.nixlore.dev>
In-Reply-To: <397452@nixpkgs.nixlore.dev>
References: <397452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397452#issuecomment-2813608941
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Your PR breaks `bolt-launcher`, these are the errors I'm getting when running it:
> > > ```
> > > ➜ nix build github:emaryn/nixpkgs/libcef#bolt-launcher
> > > 
> > > ~ 
> > > ➜ ./result/bin/bolt-launcher 
> > > [0413/132014.468281:WARNING:alloy_main_delegate.cc(559)] Alloy bootstrap is deprecated and will be removed in ~M127. See https://github.com/chromiumembedded/cef/issues/3685
> > > [0100/000000.850268:ERROR:zygote_linux.cc(634)] Zygote could not fork: process_type gpu-process numfds 3 child_pid -1
> > > [0100/000000.850366:ERROR:zygote_linux.cc(666)] write: Broken pipe (32)
> > > ```
> > > 
> > > 
> > >     
> > >       
> > >     
> > > 
> > >       
> > >     
> > > 
> > >     
> > >   
> > > I'm unsure what this is caused by, I know that we managed to fix it in the previous version (it might be some dependency missing).
> > 
> > 
> > It now builds further, but still fails at:
> > ```
> > Running phase: installPhase
> > @nix { "action": "setPhase", "phase": "installPhase" }
> > patchelf: getting info about '../Release/chrome_crashpad_handler': No such file or directory
> > lines 234-276/276 (END)
> > ```
> 
> From my perspective, it's now fixed.

Also works for me. Thanks a lot! We ran into so many issues due to `libcef` being packaged incorrectly, this is awesome for all packages depending on it (iirc a lot of them essentially did something similar to us, i.e repackage it at derivation level).
