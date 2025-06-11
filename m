From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 11 Jun 2025 11:08:04 +0000
Message-ID: <415566.c2962260720@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2962260720
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we clarify what deprecation/support actually means in this context? Can packages still declare that OS as a supported platform even if there aren't going to be caches, CI builds etc?

Well, ultimately it just means what we’ll support – whatever you can get working might work, but it’s up to you to keep it working. But in practice, you’d have to build hundreds to thousands of packages to get anything running once the builders stop, and there’d be no expectation that any contributor avoid breaking the platform. In practice, I expect things would break quickly: we’d have no reason to avoid using AArch64‐only SDK versions in core packages or work around toolchain updates and Apple source releases that drop upstream support for `x86_64-darwin`, `x86_64-darwin` would be left out the next time we need to update the bootstrap tools, and there’s a non‐trivial amount of things for `x86_64-darwin` support across the tree that we’d want to clean up to reduce maintenance burden.

Once we do drop support it’s unlikely the Darwin team will want to devote our limited time to reviewing things related to it, so I’d expect we’d hard‐drop `x86_64-darwin` quickly and that it’d work about as much as any random triple configuration you can feed Nixpkgs (i.e., “if you’re an expert and have a free week you can probably get something running”). I can imagine some flexibility here if we drop full support before Apple does, however; maybe even continuing to build a handful of core packages so that the toolchain continues running, even if we stop building the entire package set. But I’m not sure how much value that would provide people in practice and it would probably send mixed messages about support that might not be helpful. Some important things like Wine still rely on `x86_64-darwin` for now, though, so it’s certainly possible there’d be some level of partial support, like `i686-linux` gets for Wine and Steam itself, if that doesn’t change before we decide to drop it.

Ultimately `x86_64-darwin` is going to become a retrocomputing concern within the next few years, and as much as I do appreciate retrocomputing it’s not something we have the resources to keep going. Darwin support in Nixpkgs stagnated for a few years and I wouldn’t want to see that happen again for the sake of an increasingly marginal platform. Not that I wouldn’t be delighted to see a Nixpkgs fork that brings back PowerPC too :)

(I don’t want to be dismissive of people still using the platform – I currently daily drive an Intel MacBook Pro! If I was just making decisions based on what’s convenient for me personally I’d stretch out `x86_64-darwin` support further, but it’s clear to me the writing is on the wall and we’re going to have to focus exclusively on `aarch64-darwin` in the relatively near future.)

> We may want to be more explicit: x86_64-darwin support will be removed once it is no longer possible to target it using Rosetta 2 on the latest OS release (because that’s what the builders will be running).
>
> > Updated to 26.11–27.11 based on discussion with Randy on Matrix.
> 
> If the limited Rosetta 2 works with nixpkgs, we might be able to continue support until 29.11. It depends on what exactly Apple means by that, which we (unfortunately) won’t know until the first beta with of macOS 28 is released.

I don’t think that we *definitely* want to keep supporting it while Rosetta 2 works. Let’s say that in a year’s time the macOS 27 beta is out, and that (as I expect) indicators of Intel Mac usage seem to have dropped in response to the announcement (they’re already around the percentage of users we chose to cut off by aligning with Apple’s OS support policy). There are things other than Rosetta 2 that could make it hard to continue supporting it, e.g.:

* New Swift release that can’t target `x86_64-darwin` (because Apple expects people still building `x86_64-darwin` binaries to be using old toolchains – hence the messaging around getting people on the Apple Silicon versions of apps) – especially if we start using Swift Build or the source releases begin to depend on it.

* New LLVM release that can’t target `x86_64-darwin` – making us choose between splitting the LLVM versions and all the attendant headaches, holding back LLVM for all platforms, or dropping support. (I don’t expect this one to happen so quickly, but it’s not impossible.)

* Source releases that expect an AArch64‐only SDK and are a pain to backport. (You did backport a lot of things for 10.12, so maybe this won’t be so bad? But IIRC you had to use a newer SDK for some of them anyway. I can certainly imagine Apple doing a spring clean for the source releases corresponding to the first OS to drop support. Are we really going to be able to maintain support in the source releases we rely on for a dropped platform for a year+, and will we really want to? The alternative is holding back the source releases for `x86_64-darwin`, which has its own trade‐offs; I don’t want to go back to Darwin support in general suffering because of the much less popular platform having old versions of everything.)

And there are benefits to dropping support. Hydra has been getting slower and slower with jobset growth recently and `staging-next` cycles are taking longer than they really ought to, which is pretty bad for keeping the channels going and making sure security updates get shipped in a timely fashion. Darwin builds are a big bottleneck there (every cycle usually ends with waiting for a whole bunch of them), and `x86_64-darwin` builds bottleneck Darwin builds. @vcunat has often ended up running early parts of the cycles with `x86_64-darwin` omitted to speed things up of late, and said that he expected dropping `x86_64-darwin` would help quite a bit, though I don’t know if we have hard measurements there.

I do think that we should make sure to give reasonable notice for dropping a platform like this, and 26.11 seems like the earliest release for that. But I wouldn’t want to pre‐commit to definitely continuing to support a platform that is now dying beyond that, especially since depending on Apple’s aggressiveness it’s possible that 26.11 will have to make tough decisions between dropping `x86_64-darwin` support and putting in a bunch of effort to patch things or letting `aarch64-darwin` stagnate in favour of it. It seems like a bad idea to commit before we know what the picture looks like in a year’s time. That’s why I picked the 26.11–28.11 range originally – it’s the earliest release that could be justifiable to drop it and might potentially have reasons to, and the last release that we’d support macOS 26 regardless.

I can’t really imagine a justification for making an exception to the policy of not supporting macOS releases that are out of Apple security support that we’re just enacting this release to extend support to 29.11. I’m not sure if I’m interpreting you correctly though – I thought you were saying we should commit to 27.11 as the latest release, but I’m happy to put it back to the 26.11–28.11 range if we’re not confident about that :)
