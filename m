From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 05 Jun 2025 16:55:39 +0000
Message-ID: <379731.c2945267598@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2945267598
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly @NixOS/gnome owns this code, but it has a [lot of consumers as far as I can see](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20gnome-keyring.enable&type=code) even DEs like Cinnamon, Cosmic, Deepin. They should be at least notified of this change, since we are decoupling ssh from gnome-keyring and replacing it with gcr.
> 
> If the respective DEs implement specific functions in their code relying on gnome-keyring (not controlled by Nix), this change will likely break that.
> 
> CC:
> 
>     * [ ]  Cinnamon: @bobby285271, @mkg20001
> 
>     * [x]  DDE: @wineee
> 
>     * [ ]  Niri: @getchoo
> 
>     * [ ]  Budgie: @bobby285271 @getchoo
> 
>     * [ ]  MATE: @bobby285271, @johannesloetzsch, @romildo
> 
>     * [ ]  Pantheon: @NixOS/pantheon, @davidak, @bobby285271
> 
>     * [ ]  Ly: @Vonfry @arjan-s
> 
>     * [ ]  Cosmic: @NixOS/cosmic
> 
> 
> The team, maintainers list mostly taken from #393359, apologies if not up to date. I added some recent contributors to those modules as well.
> 
> Any GNOME team member, please feel free to unblock this.

I appreciate that you are being extra careful with adding potentially breaking changes into the repo, but I don't think it's necessary to mention all the maintainers of the affected packages, especially considering the `gcr-ssh-agent.enable` option has been enabled on every affected module (and as we discussed before, it is a one to one equivalent).

The only issue we're currently having is that some packages require `gcr-ssh-agent` during their build process (i.e. `elementary-session-settings`). I think it's a better idea to only mention it to the Pantheon team, as they are the ones who have a package that actually depends on those, and *might* be affected (even though I don't necessarily believe so, considering they simply add an autostart entry for `gnome-keyring` during their build process).
