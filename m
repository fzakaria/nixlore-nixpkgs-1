From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Wed, 12 Feb 2025 11:13:03 +0000
Message-ID: <381342.c2653405640@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2653405640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing is that in the test suite we often use the same module for multiple assertions.
I suppose a let binding could help with that, and I would be inclined to model this pattern as:
```nix
# group for a specific but large module
intTypes =
  let
    inherit (evalModules ...) config;
  in
    {
      # test cases for each assertion
      negativeInt = ... config.negativeInt ...;
    };
```

Now I'm not sure that this is even the right pattern, as it's probably better to keep the test cases small and focused, so I guess that's something to pay attention to.
I don't think we'd want to "mechanically" translate the whole thing without cleaning it up.
But doing that is also risky, because the intent of the test may not always be clear, and therefore, mistakes can be made when shrinking the context of an assertion, making the assertion ineffective or less effective by not failing.
So I guess we do want a mechanical translation anyway, certainly at first.
Test cases can be refactored later when someone dives into the subject and thoroughly understands the intricacies.
