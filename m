From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 26 Jul 2024 14:33:51 +0000
Message-ID: <327653.c2252901123@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2252901123
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Ah, no, it's set to false. I guess it's better the other way around for these purposes?

Uh, it depends… This option doesn’t affect derivations when changed to a different setting (i.e. doesn’t trigger rebuilds), but does make significant changes to the build environment (e.g. forbids access to files outside of the Nix store). Not sure if there were any discussions on changing this behavior though. This is just one a few impurities in Nix builds.

Some packages don’t build under Nix sandbox on macOS, but I don’t know the exact numbers. I’ve only had issues with a single package—`openldap` needs network for tests, and that can be easily fixed with `doCheck = false`.

For cache.nixos.org, macOS packages are built without sandbox (`sandbox = false`, or maybe `relaxed`, not sure). As long as the store path can be substituted, sandbox doesn’t really matter (because it doesn’t affect derivation hash). If you are _contributing_ to Nixpkgs, I’d say it’s best to set `sandbox = true` (though note that I’m no authority on this).

I had it set to `sandbox = true` but perhaps there are some test failures in Node.js only with sandbox disabled? Or it could be x86_64-specific. I’ll look into this on the weekend.
