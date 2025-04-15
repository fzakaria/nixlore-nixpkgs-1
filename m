From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: deprecate profile
Date: Tue, 15 Apr 2025 13:24:13 +0000
Message-ID: <383438.c2805049158@nixpkgs.nixlore.dev>
In-Reply-To: <383438@nixpkgs.nixlore.dev>
References: <383438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383438#issuecomment-2805049158
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because nobody responded here, I asked K900 and emilazy in the matrix nixpkgs / nixos contributions channel if we can merge this pr soon:

> K900: I still think we should kill that thing with fire 
> K900: And just make the profile import throw
> Me: I'd be more than happy to kill the profile
> K900: If anyone wants to deal with this, take it out of tree and let people figure out their own quality guarantees 
> Me: Ok, so you'd lime to abandon the whole module?
> K900: Yes
> K900: I don't think there's a good way to manage expectations for this 
> Nico: Alright. I'm going to update the PR later
> K900: I would like to hear what others have to say 
> K900: But my take on this has not changed, and it is Let's Just Not 
> emilazy: I think a module is fine as long as it contains a warning in the enable option
> emilazy: there is a sensible thing it could be even if it's not that thing yet. but I sympathize with just removing it too
> K900: I have overwhelming evidence people don't read module descriptions 
> magic_rb: Not module desc, lib.warn
> magic_rb: And then a hidden option to silence the warning, so you have to see the warning to know how to get rid of it
> arcayr: my entire waking life is spent pouring through one "hardened" configuration or another for whatever happens to qualify as a computer to my clients.
> arcayr: there's nothing to bench this against except someone else's yardstick as to what is acceptable 
> arcayr: unless i missed reference to a known standard 
> K900: Oh come on 
> K900: You work in infosec, you know exactly how hardening standards are 
> K900: And you know you'll never willingly subject a user to one 
> arcayr: lmao
> arcayr: not wrong 
> arcayr: if you're in a position to need a "hardened" configuration you're probably not in a position to just pull in random configurations from a nix module
> arcayr: and that's, with apologies to the author, what they are - random grab bag of settings 
> emilazy: my ideal years ago was to make hardened.nix what I think should be the defaults if everyone didn't fetishize raw performance quite so much :)
> magic_rb: For the record i agree with the above, was just pointing out the warning thing
> emilazy: but I perennially have not had the time for it, so meh
> emilazy: the current state of it is not very good
> arcayr: "hardened" has some implications beyond this
> emilazy: or more self-deprecatingly, if the fetishization priorities of performance and security were inverted, I suppose
> arcayr: if you want to pick a bunch of shit to change for security purposes it'd be far better to go read the latest cis standard for rhel and translate the configuration tbh.
> emilazy: on a desktop system the current profile is probably actively bad for security so. it's definitely a problem
> arcayr: but having used a compliant rhel: fuck that 
> Me: OK, so do you all agree to abandon  module + profile? I've got my own hardening module, which extends the nixpkgs profile but resets some of these defaults, so I'm fine with it too
> K900: IMO change the PR to yeet it, post it on Discourse, give it like a week
> K900: If no one screams, we merge
> K900: If people scream,  we tell them to pound sand and merge anyway
> K900: Screenshot this, Brian Lunduke
> arcayr: he's already beginning a screed about it i'm sure 
> K900: The woke possum mafia is taking away people's security
> K900: So we can put more gay frog juice into the water
