From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Fri, 06 Sep 2024 11:24:59 +0000
Message-ID: <339594.c2333846431@nixpkgs.nixlore.dev>
In-Reply-To: <339594@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2333846431
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From your issue description, I get it that the CAP_DAC_OVERRIDE requirement of espanso is a wayland-only thing? Is that documented somewhere? Just asking, since in that case I'll update my draft PR #328890 accordingly.
> 
> I _think_ so -- I linked to the linux installation instructions above, capabilities are only mentioned in the wayland section.

Ahh, you're right. I'll update my PR draft accordingly.


> > I'm mostly worried about upstream changes in the backend that we are unaware of and that do not cause build problems.
> 
> [..] Can you elaborate on a worst-case scenario in your mind? I want to make sure we're speaking the same language; in my mind, you're suggesting that:
> 
> 1. an upstream minor or patch-level change could reasonably change the behavior of `espanso worker`, since it's not part of their public API
> 2. if this were the case, we might update the src and do some basic testing* and find that espanso still _seems_ to work and update the derivation
> 3. at some point, someone would discover an edge case in which something wasn't working and file a bug report
> 4. in that case, we would likely have to revert the PR updating `src` -- fairly trivial to do in nixos -- and then consider other options (perhaps `security.wrappers` will have an option to intercept `/proc/self/exe` calls by then).
> 
> Is that more-or-less the risks that concern you? […]

Yes, that's basically it. In general I think it's more robust to stick to openly documented interfaces, to keep maintenance low. That's also why I still think the approach from #328890 requires probably lower maintenance of the NixOS module code (major concern for #328890) than the approach here. But given that you're involved in espanso's development definitely weakens those arguments.


> > Still, there must be more to it, right? Otherwise, why would the espanso team not make use of this themselves in their [reference systemd service](https://github.com/espanso/espanso/blob/master/espanso/src/res/linux/systemd.service)?
> 
> I might be misunderstanding -- their reference service _does_ leverage systemd's automatic service restarts: `Restart=on-failure`, which is what I was referring to. […]

Yes, but they're running `espanso launcher`, not `espanso worker`. I just wanted to point out that this is another indicator that the launcher does more than simply restarting espanso on failures.
