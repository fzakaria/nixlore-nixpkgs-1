From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Thu, 05 Sep 2024 08:12:15 +0000
Message-ID: <339594.c2330888067@nixpkgs.nixlore.dev>
In-Reply-To: <339594@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2330888067
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the discussion from #249364 (especially [this comment](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2329752759)) here, to avoid spamming that issue unnecessarily.

First of all, thanks for digging further into this approach! It's definitely worth pursuing and might be a good alternative to PR #328890.

From your issue description, I get it that the CAP_DAC_OVERRIDE requirement of espanso is a wayland-only thing? Is that documented somewhere? Just asking, since in that case I'll update my draft PR #328890 accordingly.


(quotes from #249364, [this comment](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2329752759))
> […]
> > This means that the espanso team could remove/change/substitute/rename/… that subcommand any time
> 
> True, but the nix input won't change until we change it. I've been trying to help the espanso team here and there; there's been talk about a big-ish refactor of the GUI to remove the wx dependency, but I haven't heard of any immediate plans for a major refactoring of the backend. (EDIT: [espanso roadmap](https://github.com/orgs/espanso/projects/1))

True enough, there won't be problems until we update the derivation. I'm mostly worried about upstream changes in the backend that we are unaware of and that do not cause build problems. E.g., the espanso team might keep the worker subcommand but add additional features relying on some monitor process managing the worker. We would not spot those problems on a derivation update but they could cause problems much later that might be difficult to figure out.


> > automatically restarting the worker if the configuration changed
> 
> Good point, I need to double check this. Requiring manual reload to pick up config changes would be a bit of a bummer (since they've already done the work to make this smoother).
> 
> The systemd unit should be automatically restarting on failure, which might obviate the need for some of their checks.

Good point, that definitely helps. Still, there must be more to it, right? Otherwise, why would the espanso team not make use of this themselves in their [reference systemd service](https://github.com/espanso/espanso/blob/master/espanso/src/res/linux/systemd.service)?


> > Even if it works now, it might break future features if some internals change.
> 
> That's of course possible, though I'm not sure what approach could prevent upstream changes from breaking the always-unconventional nix way. […]

That's true, it's not possible to avoid such issues. I'm just worried that this approach is more prone to these problems since (a) it relies on the seemingly not-well documented workings of an internal subcommand and (b) we might not even spot problems until much later when updating the derivation (as I mentioned above).

It seems to me that the approach via the wrapper library from #328890 (which definitely has its own problems!) has the benefit on not relying on internals (at least not much; I don't think it's likely that the espanso team changes process forking in a way that is not captures by the wrapper library) and (b) if there are upstream changes breaking that approach, we should realize this very quickly (not necessarily at build time, but the process will most likely not work at all, as it is currently the case at least on wayland).

---

Btw., I will sometime soon (currently somewhat busy) create a issue for discussing whether such problems can be handled directly by security.wrappers, as you suggested [here](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2311006923). But I think we should implement a fix for #249364 (whether this PR or https://github.com/NixOS/nixpkgs/pull/328890) anyways, since I think even if security.wrappers can handle this, it will take some time to implement such a change.
