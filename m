From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Sat, 11 Jan 2025 16:06:23 +0000
Message-ID: <372216.c2585316804@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2585316804
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant Instead of reverting, you can try and see if this works too (and would also give more data on if dconf profile stuff is causing the failure or if it's just a harmless warning):

```
programs.steam.package = pkgs.steam.override { extraEnv.DCONF_PROFILE = "steam"; }
programs.dconf.profiles.steam = {};
```

Do you have more context from your own configuration you are willing to share (even if privately) or are you willing to share the coredump?

I'm willing to help debug why/where this is failing myself, but I'm really having to guess at what you have until I can reproduce
