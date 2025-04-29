From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: allow overriding the pnpm version
Date: Tue, 29 Apr 2025 10:09:28 +0000
Message-ID: <402770.c2838209523@nixpkgs.nixlore.dev>
In-Reply-To: <402770@nixpkgs.nixlore.dev>
References: <402770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402770#issuecomment-2838209523
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that evaluating the following produces a .drv with references to `...pnpm-10.9.0.drv` on master, even though I made an override that changes the version to 11.0.0, I assume you're trying to make a usecase similar to this work:

```nix
let
  pnpm' = pkgs.pnpm_10.overrideAttrs {
    version = "11.0.0";
  }
in
pnpm'.fetchDeps {
  pname = "";
  hash = "";
}
```

However if I revert 39fcc87a1b57b, the produced drv references `...pnpm-11.0.0.drv`.

Maybe there's a better way to make pnpm work with cross-compilation while keeping a referencing the `finalPackage`?

Using the pattern proposed in this PR will break cross-compilation, right? (of course it's not top priority as we don't have many if at all successfully cross-compiling pnpm packages)

Edit: I just saw the discussion on the cross-compilation PR, sorry for the redundant info.
