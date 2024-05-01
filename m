From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 17:13:56 +0000
Message-ID: <308138.c2088787745@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088787745
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the most recent commit I was in fact able to start building freebsd14 code on this branch, with only overriding the freebsd scope with versionData, source, and patchesRoot!

```
nix-repl> :b (pkgsCross.x86_64-freebsd.freebsd.overrideScope (_: _: {
  versionData = { major = 14; minor = 0; patch = 0; };
  source = ../freebsd-src;
  patchesRoot = ../nixpkgs2/pkgs/os-specific/bsd/freebsd/patches/14.0;
})).libc
```

I think this opens the door for the more limited interface I described 30min ago that more accurately describes our support capabilities.
