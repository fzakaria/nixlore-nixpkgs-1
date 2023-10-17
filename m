From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `loginctl` user lingering configuration revisited
Date: Tue, 17 Oct 2023 15:48:18 +0000
Message-ID: <261319.c1766696058@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319#issuecomment-1766696058
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this comprehensive and welcome improvement to lingering support! The diff looks good; I can try patching this in and testing it locally, if you like, although I don't have any `mutableUsers` systems.

Thoughts on the questions:

(1) In general, my experience with nixos activation scripts is that most things are warnings, and in particular failing to successfully start/shutdown services are warnings and the activation script still runs to completion. Since this will have similar effects on failure (some services that should stop will keep running, or services that should start won't) I'd expect it to have the same severity level.

(2,3) My preference is always to use the version from the nix store rather than trust the one in `/run/current-system` to exist; for activation scripts in particular I'm not actually sure where in the process `/run/current-system` gets populated, so I don't know whether this code as written would use the `loginctl` from the previous generation or the one being activated.
