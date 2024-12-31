From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Tue, 31 Dec 2024 22:32:43 +0000
Message-ID: <367376.c2566738117@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2566738117
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to split out the super-slicer package so it no longer had the dependency on prusa-slicer, but I couldn't work out how to get that working. I _think_ the complicating factor is the use of `darwin.apple_sdk_11_0.callPackage` in `all-packages.nix`, but in honesty I didn't care enough to spend a long time on it.

In any case, @jmickelin's approach worked for me, although I modified it slightly to emulate the existing override of wxGTK in super-slicer. I'll push that patch shortly.

@cbat98 I'm baffled that you're seeing that error when it's working fine for me building out of the nixpkgs tree. Possibly you have an overlay confusing things? How do you get on with `nix-shell -p nixpkgs-review --run 'nixpkgs-review pr 367376'`, which I think enforces a clean environment?
