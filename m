From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 01:51:19 +0000
Message-ID: <307808.r2039121323@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#pullrequestreview-2039121323
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@tcheronneau Great!

It needs some minor changes though, most importantly that the test actually works. The goal for that is that one can run:

```
NIX_PATH=nixpkgs=. nix-build --no-out-link -A quickwit.tests
```

To get that to work, your PR was missing a couple entries, such as in the global list of services, and the global list of tests.

I've pushed a commit for that, please take a look. (You need to squash it before final merge.)

For me the test doesn't pass yet though.
