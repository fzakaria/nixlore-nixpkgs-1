From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Wed, 06 Aug 2025 14:06:28 +0000
Message-ID: <387158.c3160327191@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3160327191
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching rpaths is what I described as not working in a previous comment. 
Based on https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos and https://discourse.nixos.org/t/thankful-for-autopatchelfhook-for-library-dependency-tweaks/36029, I looked into `autoPatchelfHook` and tried to do something like
```nix
  nativeBuildInputs = [
   autoPatchelfHook
  ];

  runtimeDependencies = [
    lame
  ];
```
This also did not work. There has to be something I am overlooking, why did the freac devs have to make it this complicated...
