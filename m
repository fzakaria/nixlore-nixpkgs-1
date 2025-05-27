From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Tue, 27 May 2025 05:56:15 +0000
Message-ID: <371078.c2911198722@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2911198722
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this new revision that I just pushed, I used a very hacky way of handling launching Celeste from `${gameDir}/Celeste`. ~~Well, having `writableDir` and `gameDir` arguments is already very hacky, so it won't hurt if I just make it a tiny bit more hacky, right?~~

Now, if `writableDir` is set, then `${celestegame.passthru.celeste-unwrapped}/lib/Celeste/Celeste` will be a symlink pointing to `${writableDir}/Celeste`, whose content will be written the first time `${celestegame}/bin/Celeste` is launched, and the content is just executing `${celestegame}/bin/Celeste`. In this way, Olympus can launch Celeste by running `${celestegame.passthru.celeste-unwrapped}/lib/Celeste/Celeste` (or `${gameDir}/Celeste` if the user set `gameDir`) without any additional wrappers.

For those who want to manage the wrapper on their own, they can install `celestegame.passthru.celeste-unwrapped`. If one wants to use `steam-run` to launch the unwrapped version with Everest, `everest-bin` instead of `everest` need to be used (because of the aforementioned error that occurs when launching EverestSplash).
