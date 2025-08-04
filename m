From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Mon, 04 Aug 2025 02:24:29 +0000
Message-ID: <412768.c3148938327@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148938327
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally think it’s surprising that we’d not be okay with meta causing a rebuild in the package it’s attached to, but okay with it causing rebuilds in potentially thousands of downstream packages

This is also not great, but at least it does what it says on the tin.
I was coming at this from the perspective of a nixpkgs user whose previous no-rebuild overrides suddenly started being heavy after a channel bump, and from that perspective I don't think getExe is problematic. 
When I put on my nixpkgs developer hat it is of course an obvious downside in how getExe works.

> The best idea I can come up with is to lift mainProgram to be a main derivation argument, make lib.getExe prefer pkg.mainProgram and versionCheckHook use $mainProgram, and then inherit it back into meta for compatibility and external consumers. What do you think of that plan?

Great plan that moves the option to where it actually makes semantic sense.
I'm all for it!
