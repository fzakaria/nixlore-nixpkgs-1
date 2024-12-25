From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.openssh
Date: Wed, 25 Dec 2024 21:44:21 +0000
Message-ID: <340188.c2562005904@nixpkgs.nixlore.dev>
In-Reply-To: <340188@nixpkgs.nixlore.dev>
References: <340188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340188#issuecomment-2562005904
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce on current master c792c60b8a97daa7efe41a6e4954497ae410e0c1. I'm able to use the compiled `ssh` static binaries to remote into other hosts fine.

The relevant part of the configure log:

```
checking for x86_64-unknown-linux-musl-ldns-config... no
checking for ldns-config... no
checking for ldns support... yes
```

Maybe the `AC_LINK_IFELSE` link check here: https://github.com/openssh/openssh-portable/blob/1bc426f51b0a5cfdcfbd205218f0b6839ffe91e9/configure.ac#L1700 failed for whatever reason unrelated to the ldns?
