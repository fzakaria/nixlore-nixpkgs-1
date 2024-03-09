From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 09 Mar 2024 04:07:40 +0000
Message-ID: <292468.c1986720748@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1986720748
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i see a lot of `license = with licenses; [ mit ]` in PRs recently.

In my opinion, license should be a list, rather than "a list of licenses or a single license". The "singleton", even if being more typical, looks like an exception and not a rule.

So, as a personal preference, I am writing `meta.license` as a list unconditionally.

>  maintainers is plural, which implies a list

License should be called licenses, precisely because there is at least one multiple-licensed project.
But now it is too late to change that historical inconsistency...

>  seems to imply that with should basically never be used, this seems very extreme and would require rewriting basically every file in nixpkgs.

There is more: we didn't find a decent replacement for `with` yet. The best we can do is to limit its use to predictable and easy-to-not-be-fooled examples.

To me, the exceptions are single-line statements, like:

1. Lists, with the restriction that the `with` applies to each and every element:
    ```nix
       with X; [ A B C D ];
       # is shorter than
       [ X.A X.B X.C X.D ];

       # however, if X.C and X.D does not exist, use:
       (with X; [ A B ]) ++ [ C D ];
      # equivalent to
       [ X.A X.B C D ];
    ```

2. the infamous toPythonApplication: 
    ```nix
       aocd = with python3Packages; toPythonApplication aocd;
       # is shorter than
       aocd = python3Packages.toPythonApplication python3Packages.aocd;
    ```

> `meta = with lib; { }`

This was discouraged too.

https://github.com/NixOS/nixpkgs/pull/293767
