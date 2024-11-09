From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Sat, 09 Nov 2024 21:14:49 +0000
Message-ID: <354396.c2466461869@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#issuecomment-2466461869
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, yet another ffmpeg fork...

I really wish these forks just brought their patches upstream.

That said, I don't mind this but I'm not sure @Bot-wxt1221 is aware of how painful maintenance is going to be. We're not going to hold updates of the main drv back because of forks.

We can be mindful of these forks by being a bit more rigorous with our version gating logic though with the expectancy that ffmpeg forks will typically be one or two minor versions behind. So e.g. if there's a patch for 7.1, we should gate it behind a "7.1" version check rather than "7", even if the only "7" in the regular drv is "7.1".

2 things about the drv:

1. Set `pname` to something other than `ffmpeg-full`. I don't want to see build failure reports for ffmpeg-full when it's actually some fork.
2. Do you really need ffmpeg-full? If so, what for? https://github.com/NixOS/nixpkgs/issues/271863

I actually also have a different opinion w.r.t. fork source vs. patches. I think it'd be better to use a forked source tree rather than patches because our source tree will inevitably move past what the patches can support. It's better to just "pin" the source and move at the fork's pace. Keeping existing version gates around isn't that much effort for us and we should version gate new stuff anyways and the other 3 forks are in the same position.

Please use the `.override` interface to do so rather than `.overrideAttrs` though as it's the only way to do this without breaking version gating.
