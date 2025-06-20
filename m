From: "maxbol" <maxbol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azuredatastudio package is missing libsecret.so in RPATH
Date: Fri, 20 Jun 2025 06:20:17 +0000
Message-ID: <294948.c2989923141@nixpkgs.nixlore.dev>
In-Reply-To: <294948@nixpkgs.nixlore.dev>
References: <294948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294948#issuecomment-2989923141
X-GitHub-Login: maxbol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since people have been writing that this overlay is somehow impressive to them, let me say I'm glad I've helped you but it really isn't anything complicated at all. If you look at @PietroCarrara 's PR (no idea why it wasn't merged) we are essentially accomplishing the same thing, which is extending LD_LIBRARY_PATH in the binary wrapper to point to include the path of libsecret. 

(The reason we are doing this is ofcourse that NixOS doesn't have a /usr/lib or similar, all libraries live in the nix store at various locations so when a binary needs to load a library dynamically it needs some help understanding where to look for it).

The overlay is very verbose but don't let that fool you, the *only* thing we are doing at the end of the day is adding the path of libsecret to LD_LIBRARY_PATH when running azure data studio, ie the very last thing that is happening in the `fixupPhase` hook. The reason why it's so explicit is that we are replacing a big string with a slightly mutated version of the same string. We could probably do that in a more surgical way with some string replacement jujitsu, but whatever, this was a throwaway overlay made a few years ago. But we might run into trouble with it if upstream adds more steps to the fixup phase, since this overlay overwrites fixup completely.

Simply replacing `rpath` would not have sufficed, since as far as I can tell it really isn't a standard attribute of derivations at all, so it doesn't really do anything on its own (rpath by convention is the runtime library path, ie the same thing as LD_LIBRARY_PATH, the place where the binary knows to look for other libraries to load dynamically). Overriding it doesn't make the reference to it in the original package `fixupPhase` magically point to its overriden value either, that is simply not how overlays work in nixpkgs. So you always have to do something in order to replace fixupPhase, and in this case we are simply copy pasting the original declaration of the hook, and, because we have a new definition of `rpath` in our package overlay, that gets referenced when setting LD_LIBRARY_PATH.

Hope this was enlightening to someone.
