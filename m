From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 3.2.0 -> 3.2.1
Date: Fri, 28 Jun 2024 21:39:41 +0000
Message-ID: <322595.c2197694607@nixpkgs.nixlore.dev>
In-Reply-To: <322595@nixpkgs.nixlore.dev>
References: <322595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322595#issuecomment-2197694607
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue boils down to:
```
nix shell --expr 'with import ./. { }; mkShell { packages = [ qutebrowser qutebrowser-qt5 ]; }'
```
failing. This is already an issue on master, so it's unrelated to the update.
The error is coming from qtbase-setup-hook, which seems to be triggered by `mkShell`, for some reason: I don't think it should do any of this because we're not trying to set up a build environment. Using `buildEnv` instead "works", in the sense that you merely get collision, as expected.

Summing up, I'd say this is a bug in `mkShell` (it shouldn't load a setup hook) and a deficiency in nixpkgs-review (it should try to avoid conflicting packages).
