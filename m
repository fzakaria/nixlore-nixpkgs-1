From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatjson5: init at 0.2.6
Date: Tue, 16 Jan 2024 18:10:30 +0000
Message-ID: <278690.r1824501207@nixpkgs.nixlore.dev>
In-Reply-To: <278690@nixpkgs.nixlore.dev>
References: <278690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278690#pullrequestreview-1824501207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't compile on Darwin ? I think you're missing dependencies for Darwin.
If you do not run Darwin, it's not so hard to add, maybe something like that should do it:

```
  nativeBuildInputs = [ ... ] ++ lib.optionals (stdenv.isDarwin) [ darwin.apple_sdk.frameworks.Security ];
```

There's quite a few examples in `nixpkgs`.
