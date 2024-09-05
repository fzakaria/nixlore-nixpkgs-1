From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Thu, 05 Sep 2024 17:21:17 +0000
Message-ID: <339594.c2332263261@nixpkgs.nixlore.dev>
In-Reply-To: <339594@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2332263261
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From your issue description, I get it that the CAP_DAC_OVERRIDE requirement of espanso is a wayland-only thing? Is that documented somewhere? Just asking, since in that case I'll update my draft PR https://github.com/NixOS/nixpkgs/pull/328890 accordingly.

I *think* so -- I linked to the linux installation instructions above, capabilities are only mentioned in the wayland section.

> I'm mostly worried about upstream changes in the backend that we are unaware of and that do not cause build problems.

Certainly possible, but I think you might be over-worried here. I am involved in espanso development and intend to become more involved over time. Similarly, I'm listed as a maintainer of the espanso package and module; with any luck I'll be able to help watch for issues here going forward.

Can you elaborate on a worst-case scenario in your mind? I want to make sure we're speaking the same language; in my mind, you're suggesting that:

1. an upstream minor or patch-level change could reasonably change the behavior of `espanso worker`, since it's not part of their public API
2. if this were the case, we might update the src and do some basic testing\* and find that espanso still *seems* to work and update the derivation
3. at some point, someone would discover an edge case in which something wasn't working and file a bug report
4. in that case, we would likely have to revert the PR updating `src` -- fairly trivial to do in nixos -- and then consider other options (perhaps `security.wrappers` will have an option to intercept `/proc/self/exe` calls by then).

Is that more-or-less the risks that concern you? As a hobbyist self-taught programmer, sometimes I am completely blind to the concerns that professionals assume I am taking into account.

\* perhaps we could consider adding a nixos test for espanso?

> Still, there must be more to it, right? Otherwise, why would the espanso team not make use of this themselves in their [reference systemd service](https://github.com/espanso/espanso/blob/master/espanso/src/res/linux/systemd.service)?

I might be misunderstanding -- their reference service *does* leverage systemd's automatic service restarts: `Restart=on-failure`, which is what I was referring to.

Also -- for context -- espanso's creator and primary dev @federico-terzi has done an amazing job but has openly noted that he is not going to be able to focus on espanso for the time being (https://github.com/espanso/espanso/issues/1742); @AucaCoyan and others have stepped up, but issues like https://github.com/espanso/espanso/issues/1953, https://github.com/espanso/espanso/pull/1963, and many others show that there is still a lot of work to be done to even get development back on track. I only bring this up to point out that they are an extremely welcoming community that is hungry for additional contributors; I still think that an upstream patch should be considered if we can come up with a strategy that would ameliorate nix issues and be a win (or net even) for the espanso team. They've showed a lot of flexibility working with 3rd party package management in the past (https://github.com/espanso/espanso/issues/615) and are generally very nice people.
