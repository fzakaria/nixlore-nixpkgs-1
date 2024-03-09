From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 09 Mar 2024 14:57:09 +0000
Message-ID: <292468.c1986877948@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1986877948
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the 5 lines of the (usually trivial) meta attribute

1. Technically the current `meta` recognizes 10 sub-attributes;
2. "It just works" is not a serious reason to make an exception to nested with;
3. The argument can be reversed: if the scope is so small, then there is no tactile gain in squeezing some bytes in it;
4. Further, it brings consistency to the use of `with`, avoiding arguments of "small enough":
    - No nested with
    - One line is small, two or more is big.
   
5. Being blunt, I have seen no reason for the guidelines above, besides "saving 10 characters per line" 
    - it would be no more than 100 bytes per file (per worst hypothesis usage on meta attrs)
    - or less than 8MB on the whole repo (worst hypothesis usage of each and every entry of `find ./my-local-clone-of-nixpkgs`).
