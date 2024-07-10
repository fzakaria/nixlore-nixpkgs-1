From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Wed, 10 Jul 2024 05:58:39 +0000
Message-ID: <320328.c2219624783@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#issuecomment-2219624783
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There is few to no benefit on "factoring the common terms" since the common term is too small.

I find this 👆 very helpful as a general guidance, thanks @AndersonTorres.

Regarding maintainers, would setting the maintainers by platforms be useful? E.g.:

```nix
meta {
  # …
  maintainers = with lib.maintainers; [
    ] ++ lib.optionals stdenv.isDarwin [
      afh
    ] ++ lib.optionals stdenv.isLinux [
      AndersonTorres
    ];
}
```

I'm not sure I completely understand your example of a third person wanting to contribute to the Apple package. Let me rephrase in my own words to see if I did:
If a single package that needs to be written very differently per platform, due to the installation method on the platform, it is possible that an update to the Apple part could break the Linux part, yet the Apple contributors/maintainers may not be able to check the Linux part and the Linux contributors/maintainers may not be able to check the Apple part, creating a situation where there are unnecessary complications to move forward with the proposed changes?
Did I get that right?
