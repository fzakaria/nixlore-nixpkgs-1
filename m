From: "ErnWong" <ErnWong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: waveterm
Date: Sun, 14 Apr 2024 22:41:01 +0000
Message-ID: <280566.c2054207556@nixpkgs.nixlore.dev>
In-Reply-To: <280566@nixpkgs.nixlore.dev>
References: <280566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280566#issuecomment-2054207556
X-GitHub-Login: ErnWong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my attempt at cobbling something together for linux, which seems to be working locally for me (well, it's "working" in the sense that it builds, the GUI shows up and the basic shell features seem to be working): https://github.com/ErnWong/dotfiles/blob/689d0fe8932a188f524c20bd8121fc3bfc8ce6ed/pkgs/waveterm/default.nix

```
nix shell github:ErnWong/dotfiles#waveterm --command waveterm   
```

I wasn't able to get it building using the provided scripthaus scripts yet, but I'm also quite inexperienced in this area so that could be why. I'm currently using `buildGoModule` and `mkYarnPackage` instead, basing it off from a bunch of other electron and go packages on nixpkgs. I haven't carried across all the build flags from waveterm's provided scripthaus scripts though, and you might also see some vestigial code that I copied from other packages that don't apply for waveterm which I haven't cleaned up yet. If I have time I might give the scripthaus scripts another try.

Some other remaining todos that I'm aware of include the desktop icon, getting it working on darwin, checking the AI features, checking that the package includes all the dependencies it needs at runtime, and fixing a failing test regarding command completions.

Please feel free to continue working off from what I have if it helps, especially if I don't get back to this soon.
