From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix search` prints warnings due to deprecated package sets
Date: Fri, 16 May 2025 19:26:03 +0000
Message-ID: <407398.c2887515796@nixpkgs.nixlore.dev>
In-Reply-To: <407398@nixpkgs.nixlore.dev>
References: <407398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407398#issuecomment-2887515796
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan I could indeed, but I would like to improve the poor UX somewhat upstream of "my computer" if I'm able to :)

@emilazy:

> The old SDKs are attribute sets which contain derivations a couple levels down.

Ok, I see. I think a plan in that case is to tweak the various definitions of `mkStub` in `pkgs/os-specific/darwin/apple-sdk-*` and `darwin-aliases.nix` to use `lib.warnOnInstantiate` on the derivation they produce, so uses that reach all the way down to a derivation will warn, and remove the `warnStub` usages on `apple_sdk_11_0` and `apple_sdk_12_3`. Would you be able to review a PR if I submit one, please? (I lack a Darwin machine to test with and a bunch of this stuff is producing eval errors for me because of that)

I guess this means that potentially the context of "this is related to `apple_sdk_11_0`/`apple_sdk_12_3`" might get lost, hm. I'll try to have a think... (Ultimately it would be really nice to have something that just magically™ recurses til it finds something that's either not an attrset (and then emits a warning) or is a derivation (and then wraps it in `warnOnInstantiate`), but I don't know that I'm capable of writing something like that in the near future.)

> (I didn’t know about `lib.warnOnInstantiate`, sorry.)

No worries! I didn't really manage to announce it or document it well 🫠
