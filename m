From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Sat, 01 Mar 2025 21:53:00 +0000
Message-ID: <333900.c2692436698@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-2692436698
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/386225 to pin down at least some of the currently expected (expectable?) behavior.

Might be good to reduce the number of possible argument shapes, but also move the "derivation arguments" into their own argument attribute so that the non-derivation arguments like yours don't mix with the derivation arguments.
Something like:

```nix
srcOnly {
  drv = hello;
  suffix = false;
}
```

But maybe there's a better way to do it, idk. (and I'm not the author)
