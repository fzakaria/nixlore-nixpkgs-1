From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split zfs-import-* services into import and key load
Date: Tue, 11 Mar 2025 06:26:48 +0000
Message-ID: <388354.c2712816299@nixpkgs.nixlore.dev>
In-Reply-To: <388354@nixpkgs.nixlore.dev>
References: <388354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388354#issuecomment-2712816299
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the reason I do it that way is because I exert some unusually significant custom control over the specifics of these things in my systems. No doubt it's because I know it too well :P But my setup is really specific. The keys to decrypt the zfs dataset are on the same pool, protected with LUKS. That's... uh... weird :P And frankly I could have done something similar by disabling `boot.zfs.requestEncryptionCredentials` and adding manual things on top of that, but I figured if I was going to do manual things I might as well just simplify it for my specific use case. (I was eager to remove the timeout and scripting logic in nixpkgs, as I prefer those to be minimized)

Point being, I think you can still pretty much do what I did with the existing stuff, but maybe it'll be a little cringeworthy if you examined it as an outsider.

Ok, motivations aside, as for whether or not we should make the split in nixpkgs... I think the problem gets more complicated when you try to apply it to a general purpose use case like nixpkgs. Now we don't just have to think of the specific layout I chose for my pool, but the fine-grained layouts that are possible. It's not just "import" and then "load key", it's "import {x,y,z}" and "load key {a,b,c}" in arbitrarily complex orientation. I think we would have to simplify the problem to knowing ahead of time which datasets need a decryption key.

There's a ton of design space here. I've described some fraction of the problem, and I'm sure we could come up with more. This isn't to say "let's not do anything", but rather to say "let's be pretty careful about it". Obviously the simplest solution is to just have the user specify the entire dataset hierarchy and key hierarchy in the nixos config, but that somewhat defeats some of the nice properties of zfs. A desirable middle ground has to be found.
