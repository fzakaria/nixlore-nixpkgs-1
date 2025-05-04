From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] octave: 9.4.0 -> 10.1.0
Date: Sun, 04 May 2025 15:58:14 +0000
Message-ID: <394495.c2849289658@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495#issuecomment-2849289658
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this @doronbehar. I've been swamped this past month and couldn't get to it. There a whole bunch of outstanding auto-updates to some Octave packages that can be looked at too. Some of these minor version bumps may fix the incompatibilities with Octave 10. 

Perhaps we should use a predicate function to mark if an octave package is broken? Something like 
```nix
meta.broken = version-greater 10 (packageVersion finalOctave)
```

That way overrides/overlays on Octave to use older versions don't continue to have packages marked as broken.
