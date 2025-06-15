From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sun, 15 Jun 2025 01:39:30 +0000
Message-ID: <414318.c2973419763@nixpkgs.nixlore.dev>
In-Reply-To: <414318@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#issuecomment-2973419763
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if you suggest something different.

I got nothing. Had it building from source like 3 years ago with very small patching (shebangs and pkg-config business) but didn't know what to do about the signing, self-updating, etc.

> Should I list this dependency somewhere or is there a way to warn users when installing this package?

Was wondering the same myself. There are utils for triggering warnings on evaluation, but AFAICT no way to consult nixos settings from inside a derivation's eval or build since that's impure.

I also don't think we can do that automatically at the package level, since it won't work for non-nixos but maybe there could be a trivial nixos module wrapping the package and implying the setting?

To me, it being NixOS *and* Portugal specific makes it sound not worthwhile standalone though... I see there's a similar packaged app for the [Belgian eID](https://github.com/NixOS/nixpkgs/blob/9255ecfc7746a238d3a924506bbd688f573d5830/pkgs/tools/security/eid-mw/default.nix#L95) and wouldn't you know it, just such a trivial module for the [German eID](https://github.com/NixOS/nixpkgs/blob/9255ecfc7746a238d3a924506bbd688f573d5830/nixos/modules/programs/ausweisapp.nix)

I'm thinking we can add a trivial module for now, and then later maybe group up these eID modules hierarchically
