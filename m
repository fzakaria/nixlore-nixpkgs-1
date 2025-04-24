From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor is broken
Date: Thu, 24 Apr 2025 08:03:34 +0000
Message-ID: <347490.c2826723412@nixpkgs.nixlore.dev>
In-Reply-To: <347490@nixpkgs.nixlore.dev>
References: <347490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347490#issuecomment-2826723412
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue: https://gitlab.com/apparmor/apparmor/-/blob/887ff42043e98a4bf59b206056a8a740c57c7c4d/binutils/aa_status.c#L243

They just exit if there is no profiles loaded. Arguably, this is silly. I might poke it and submit a patch upstream, but this doesn't seem to be a nix bug.

If you mean to add profiles, you need to actually load them. Be aware:
```nix
security.apparmor.packages = with pkgs; [ apparmor-profiles ]; # this is NOT enough by itself
security.apparmor.policies.firefox.path = "${pkgs.apparmor-profiles}/etc/apparmor.d/firefox"; # you want this to switch on one profile
```

There is currently no good way to turn on all profiles. I poked that for a while, but every solution i could come up with would inherently be IFD, which is disallowed in nixpkgs.
