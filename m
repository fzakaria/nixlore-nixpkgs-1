From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: any package using configure fails to build with native cross compilation when linker is lld
Date: Fri, 08 Aug 2025 01:16:46 +0000
Message-ID: <420790.c3166280470@nixpkgs.nixlore.dev>
In-Reply-To: <420790@nixpkgs.nixlore.dev>
References: <420790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420790#issuecomment-3166280470
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais' [comment](https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3158242149) inspired me to try and use the vendor component to convince configure scripts that we are cross compiling:

```nix
with import ./. { crossSystem = { config = "x86_64-none-linux-gnu"; linker = "lld"; }; }; hello
```

This is a little bit tricky since Nixpkgs does restrict the vendor string to some known ones and `config.sub` may change the vendor string in some cases, but `none` seems to work here. It's pretty hacky though.

---

The issue you are seeing with `unknown` as vendor looks very suspicious and should probably be investigated. May be a gcc bug or a bug in our packaging/cc-wrapper. Surely we can convince gcc to call the prefixed linker if we force it to be prefixed…
