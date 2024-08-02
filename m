From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Fri, 02 Aug 2024 01:36:53 +0000
Message-ID: <328428.c2264326603@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2264326603
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If defaulting the features to `? !xev{d,e}.meta.broken` is preferred I'm perfectly fine with updating this PR. Just let me know what direction is preferred : )

I prefer it :)

> I’m genuinely curious as to how such fine‐grained configurability has proven helpful!

It's helpful for precisely the situations such as this. Notice how @toonn didn't have to touch any implementation details whatsoever here but merely adjust the declarative policy? If you look at the implementation, notice that it is super simple and repetitive. We could perhaps even automate away most of the repetition. (Well, I was nerdsniped by this discussion just now and had an idea that I'll now attempt to implement.)

If you look at the flag defaults, there's lots of platform or version specific logic that we can adjust at any point in a manner like this. This is also true for external users.

This fine-grained flags system is what allows us to keep as close to a full feature set as possible without compromising other platforms or versions. Without it, we'd only be able to enable the intersection of flags that work on all platforms and versions.

> Who is setting `withSwScaleAlpha = false;` and can we really support them better than an `.overrideAttrs`/patched derivation would? :)

I agree that some of the flags could probably be removed. When I refactored the ffmpeg derivations, I opted to simply retain the existing ones and keep the result as close as possible. (I even had the drvs be 1:1 the same modulo configureFlags and buildInputs order.)

I'd like to challenge the second thought of yours however: Go try and remove a feature flag aswell a dependency using `.overrideAttrs`. You'd have to construct non-trivial filters for either and that's all but idiomatic or convenient.

Meanwhile having these flags present costs us nearly nothing. If we had something like https://github.com/NixOS/nixpkgs/pull/312432 we would even be able to spin out this slight complexity into a separate code unit using a few rather idiomatic patterns.

`.overrideAttrs` can be likened to a scalpel. It's a precise cutting tool that requires skill and knowledge to use properly but it is unsuited for rougher work such as chopping vegetables where larger knifes or specialised tools reign supreme. You could cut an apple using a scalpel but wouldn't you rather use one of [these](https://upload.wikimedia.org/wikipedia/commons/2/25/AppleCorer%26Slicer.JPG)?
