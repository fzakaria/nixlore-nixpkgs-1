From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with ALSA when enabled via PipeWire
Date: Thu, 01 Aug 2024 19:15:02 +0000
Message-ID: <330606.c2263790156@nixpkgs.nixlore.dev>
In-Reply-To: <330606@nixpkgs.nixlore.dev>
References: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606#issuecomment-2263790156
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: PipeWire ***does*** handle persistence on its own without ALSA, but it is probably broken for many cards (see link below); enabling ALSA persistence is not the solution.

> EDIT: On a slightly different note, I was under the impression that PipeWire had a sound state saving mechanism that clashed with ALSA's. Is that not the case?

One can consult `~/.local/state/wireplumber` to see what data it stores. & at least for me it seems it is storing volumes in `default-routes`. So to answer the question, yes, but…

There is [this problem](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3677#note_2182479) where many (especially USB) devices have mixer controls with names PipeWire doesn't recognize. With cards that don't suffer from this, when you set the volume in PipeWire, you can observe this:

1. open alsamixer to the card in question
2. set volume in a PipeWire native tool (e.g. your DE's tool)
3. volume of the underlying card should change

E.g. this is the case for my builtin Intel HDA audio, but not for my USB DAC, which simply has one control named "PCM". So I think this, & potentially other issues similar to it (if any), are the crux of the problem, as exemplified by PipeWire handling persistence on its own for my Intel HDA card just fine & not for my USB DAC.

So yes, PipeWire does have persistence, just…make sure it's actually working with your hardware!

EDIT: simpler test for whether your card may not be using PipeWire volume persistence:
1. find your card number with `aplay -L`
2. `amixer -c <card #> controls | grep -F 'Master Playback Volume'`
3. if the above returns nothing, PipeWire persistence isn't working for your card.

This tests for the existence of `SINK_VOL_NAME` in the PipeWire source, which is the control it uses to set the card's volume. If it can't find it, it will not be able to store its volume.
