From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Tue, 18 Mar 2025 13:41:12 +0000
Message-ID: <390147.c2733291062@nixpkgs.nixlore.dev>
In-Reply-To: <390147@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#issuecomment-2733291062
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should also port this into the package exposed by `treefmt`'s flake.

Would it make sense for treefmt's flake to inherit and/or override the impl directly from nixpkgs, instead of re-implementing or copy-pasting it?

Something like:

```nix
{
  passthru = {
    withConfig = pkgs.treefmt.withConfig.override {
      treefmt = finalAttrs.finalPackage;
    };
    buildConfig = pkgs.treefmt.buildConfig.override {
      treefmt = finalAttrs.finalPackage;
    };
  };
}
```

I like the idea or re-using/sharing implementations wherever possible, to ease maintenance and keep related projects in sync with each other.
