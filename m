From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 10 Jul 2025 12:30:35 +0000
Message-ID: <419026.c3057256834@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3057256834
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this makes sense:

```
$ nix build nixpkgs#pkgsCross.aarch64-darwin.jetbrains.idea-community-bin

$ ls -l result/bin
total 4
-r-xr-xr-x 2 root root 125 Jan  1  1970 idea*

$ cat result/bin/idea
open -na '/nix/store/lljyh8542wbnriys688csm5z9vqdc3gn-idea-community-2025.1.3/Applications/IntelliJ IDEA CE.app' --args "$@"
```

Which comes from: https://github.com/NixOS/nixpkgs/blob/b55655f5a45f8019ab80914f2daf648ef8043a5f/pkgs/applications/editors/jetbrains/bin/darwin.nix#L44-L46

I wonder if simply adding a shebang to the wrapper would be enough for `lipo` to correctly identify it?

----

What's interesting is that this implementation hasn't significantly changed since it was added ~3yrs ago in 5497a9278617bcad5151fcb0f628fb7c5dcd1f65 (https://github.com/NixOS/nixpkgs/pull/160115), which was focused on _adding_ support for arm-darwin...
