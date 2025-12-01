From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Mon, 01 Dec 2025 14:55:17 +0000
Message-ID: <412768.c3597000544@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3597000544
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The best idea I can come up with is to lift mainProgram to be a main derivation argument, make lib.getExe prefer pkg.mainProgram and versionCheckHook use $mainProgram, and then inherit it back into meta for compatibility and external consumers. What do you think of that plan?
>
> Great plan that moves the option to where it actually makes semantic sense.
I'm all for it!

Should probably have been the first choice (if I understand you: start deprecating `drv.meta.mainProgram`, move to `drv`). A rather questionable change, and the more questionable to make it into the release? Despite the relatable motivation
