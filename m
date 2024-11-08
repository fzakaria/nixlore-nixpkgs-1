From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 08 Nov 2024 17:49:13 +0000
Message-ID: <306767.c2465424744@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2465424744
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this is not an excuse, but there's already so many packages in legally gray area in Nixpkgs, many of which are even clearly and explicitly illegal (examples at the end if you are curious).

Those need to receive the same scrutiny, especially the latter category.

> AFAIK, there isn't a global policy forbidding those expressions, so the question can either be:

There is no global policy on most things. This is my own opinion on the matter, not anybody else's.

>     * why `perfect_dark` in particular should be rejected?

The specific game does not matter. I came across this one before I did the others.

>     * or why isn't there a global policy rejecting all the others?

That'd require an RFC that someone would need to write, get a lawyer's opinion on and push to the end. I imagine we do need such a policy and will have it at some point. Until then, I'd prefer to not jeopardise the entire project in predictable manners; that's just common sense.

> I think a more accurate description is "has not been produced through legally-proven-safe (as in court-tested) means".

IANAL but, a decomp from the original machine code is very clearly a derivative work of the machine code which in turn is a derivative work of the original authors's code.

> Even Wine/Proton, which has not been developed through clean room R-E, is also in this gray area, Microsoft might attack the project at any time, and NixOS builds and hosts this project's binaries. There's really so many other examples.

Clean-room reverse engineering is court tested AFAIK. It would be absolutely fine IMV.

The WINE project actually has strict policies w.r.t. exactly this in order to minimise the risk of ever receiving legal action from daddy M$.

The actual grey area of looking at a decomp yourself but only to inform yourself on internal interfaces and algorithms and then re-building the code through your own creative processes ("dirty-room" RE?) would be fine IMPV, though still hairy.

Unless you can get the person who did it testify which case it is beyond a reasonable doubt, I'm going to assume a "decomp" is a derivative work.

> I'm pretty sure there's nothing they can do in particular.

No, they can do either option of what I said and that would make me give my approval to this PR.

> the emulation scene has been living in this gray area for decades, we won't know for sure until it is settled in court

That'd be news to me as emulation in general has been proven legal in court to a point where I don't see a great risk. If even Oracle lawyers can't make APIs copyrightable, we don't need to worry.

> for each country in the world.

I'm only concerned about two legal standards here: The U.S.' because we're hosted on Github and the EU's because the NixOS foundation is a Dutch Stichting. All others don't have much bearing on us for now.

The problem is mostly the U.S. here with its batshit crazy corpocracy laws.

(If we moved off of Github onto something with EU domicile, this wouldn't be much of an issue IMV btw. Something, something bagels and ice cream.)

> I don't think they care about convincing people that their project is legally safe, they know they can't. They don't even mention anywhere this subject.

That's the reason I'm so apprehensive here.

> Neither did game console emulation and decompilation projects convinced other Nixpkgs devs "beyond a reasonable doubt that their code is legally produced such that there is no reasonable way to argue that we knowingly participated in copyright infringement".

I think you're massively misrepresenting the emulation community here. Many projects have taken great efforts in order to stay in the clear legally.

Not all of them and I will advocate for their removal if they too give me a whiff of blatant copyright infringement.

> I really think we are taking all the caution necessary. If we are not, dozen of other projects would need to be purged from Nixpkgs at least.

Um, *yes*.

> In Nixpkgs, we already have lots of things derived from Nintendo:
> 
>     * many **dozens** of emulators for their consoles (RMG, mupen64plus, ryujinx, melonDS, cen64, zsnes, dolphin...)

I'm not intimately familiar with each of them but I recognise a few names that have stood the test of time and what I like to call the "Android-test" (aka. has the android port not stirred legal action from Ninty yet).

>     * Decompiled games (like this PR):
>    
>       * sm64ex (Super Mario 64)
>       * shipwright (Zelda: Ocarina of Time)
>       * 2Ship2Harkinian (Zelda: Majora's Mask)

As mentioned, clean-room and (depending on the circumstances) perhaps "dirty-room" RE games are fine IMV. We will definitely have to check whether it's actually the case with the ones we currently have and yeet the risky ones.

> Importantly, when Nintendo DMCA'd `ryujinx`

Contrary to popular belief, Ryujinx was *not* DMCA'd. Its takedown was a *private* "settlement" between Ninty and gdkchan; we don't know the details. It could have been shut-up money or even the mafia for all we know.  
Though if Ninty didn't try legal BS first, that's a pretty good sign that they couldn't if you ask me. 

> and `yuzu`, Nixpkgs wasn't affected, because again, nothing is hosted or built on NixOS infra.

Yuzu was hosted on NixOS infra and Ryujinx continues to be.

> And btw, Perfect Dark is owned by Microsoft, not Nintendo.

Same difference.

> Who is "We" here? Many other contributors did already make it happen :/

You, me; anyone involved in the project.

Just because they may not have been aware of the risks doesn't mean they want the project to be DMCA'd.

> Fortunately, it's not owned by Nintendo

Read the cover of the cartridge you're holding more closely and you'll discover that it's "distributed exclusively" by Ninty. While they do not own all of the IP, they still own *some* rights to it.

(They technically also own much of the N64 "standard" in the form of patents but those must have all expired by now.)

> even when they did DCMA'd `yuzu` and `ruyjinx`, Nixpkgs wasn't affected.

That's dangerous thinking. Nix isn't even on the radar of most nerds, let alone the general public. We have no way of knowing what Ninty would have done if they were aware of us.

> `boot.zfs.removeLinuxDRM`: clearly breaks the kernel's GPL and therefor illegal

Illegal to distribute and we don't.

You can make such modifications to your Linux kernel and use it yourself but you aren't allowed to distribute it to others in any form. (AFAIK, IANAL.)

> `networking.wireless.athUserRegulatoryDomain`: builds a driver not enforcing radio regulations, extremely illegal.

Illegal to *operate* depending on where you are. Not an issue of copyright though, so not exactly relevant to this case.

I'm not familiar with the laws surrounding this but I don't think breaking them has nearly the same severity as copyright infringement.

> mesa's `enablePatentEncumberedCodecs`, which is enabled by default: Illegal where software patents are a thing.

Only an issue for the distributor of the binaries which is the NixOS Foundation. The Netherlands doesn't care about software patents to my knowledge. (At least not to a degree that would affect distribution of codecs; see also France's VideoLAN who also don't give a hoot about MPEG's patent trolls when hosting VLC on their website)

> maybe you didn't see that this package can't work on its own and still requires the user to provide the actual game's ROM (which contains all the copyrighted data and artwork)

That's not what I'm primarily concerned with. I'm concerned with the license of the upstream project you're packaging because if it's a derivative work of the perfect dark ROM, that means they aren't allowed to distribute it and we shouldn't help people in infringing on copyright this blatantly.

The assets are another issue actually. If you could reasonably make the case that the vast majority of users aren't going to dump their cartridges but rather acquire the ROMs illegally, you could make the argument that the purpose of the program is to pirate. That's the case Ninty made in the Yuzu SLAPP. It was settled out of court, so we don't know whether that argument stands but I could see it given the crazy U.S. copyright laws.

As someone who's looked into dumping N64 cartridges before, I don't think many people are doing that, soooo :/

OTOH we package Mupen which has the same issue but has stood the time- and Android tests, so I'd be willing to take that particular risk.
