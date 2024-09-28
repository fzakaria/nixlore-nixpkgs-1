From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Sat, 28 Sep 2024 19:37:16 +0000
Message-ID: <332341.c2380875376@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2380875376
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to pass files as an explicit argument when packages are not explicitly defined in `pkgs/top-level/all-packages.nix`, but in `pkgs/by-name/*/*`?

Thanks for the question, Noah (@trueNAHO).

In this case, you want to have `pkgs/by-name/an/antora-lunr-extension/package.nix` accept `antora`, then do:

```
passthru.tests.run = antora.tests.run.override { antora-lunr-extension-test = true; };
```

Instead of taking a dependency in your derivation on a _path_, take a dependency on the _package_.

I think it's also fine to do some copying -- in other words, have one test for antora, and another for the lunr extension. They'll happen to share a lot of stuff, but that's OK.
