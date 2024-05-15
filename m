From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: build with private components, adjust license
Date: Wed, 15 May 2024 18:00:25 +0000
Message-ID: <311924.c2113134729@nixpkgs.nixlore.dev>
In-Reply-To: <311924@nixpkgs.nixlore.dev>
References: <311924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311924#issuecomment-2113134729
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be willing to take maintainership, regardless of which way we go here?

Hmm, actually, probably not. My work schedule can be unpredictable at times, and I'm afraid of the scenario where upstream makes some big change that breaks the build script and I don't have the time to fix it. Not that unlikely of a scenario, seeing as they're planning on moving from extended support release to rapid releases soon.

I wouldn't mind being _added_ as a maintainer, but I definitely wouldn't want to be the _only_ one for that reason.

Think I'll probably close this PR then for now, but if someone else wants to have the torch, feel free to use this as a base for your own.

-----

In the meantime, if someone stumbles across this wanting workspaces in their Floorp, and also doesn't mind to compile the entire thing from scratch for every update, you can add this in your nix config instead of `pkgs.floorp`:

```nix
(pkgs.wrapFirefox
  (pkgs.floorp-unwrapped.overrideAttrs (old: {
    configureFlags = (old.configureFlags or [ ]) ++ [
      "--enable-private-components"
    ];
  }))
  { })
```

Note that this will pull in `unfree` code to your installation!
