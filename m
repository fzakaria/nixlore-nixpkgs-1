From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 18:54:45 +0000
Message-ID: <411958.c3039709870@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3039709870
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's fair to do this for the beta releases, but not for anything else such as a recent git state (if that's even usable at all): if people want to tinker with that, they should use the builder (and that brings me to the conclusion we've had before: we should still expose the builders -- not in this PR of course).

I had a look at this - and I think we actually expose the builder well already. That's because the arguments passed via the `<major>.nix` files (version, rev, hash) are part of the `.override` interface. Thus, we don't need to go back to `overrideAttrs` hackery, but can just do this (current latest commit on postgres' master):
```nix
postgresql_18.override {
  version = "19dev";
  rev = "144ad723a4484927266a316d1c9550d56745ff67";
  hash = "sha256-QY4Ki7kjSw3bSf4XJRNX3Ggu0RK91h+w1gL4WWspZxY=";
}
```
Of course, if this ever needs adjustments in the builder for the new version, we might have to do that, even though we don't have that version in-tree, yet. But we can see case-by-case once we get there.
