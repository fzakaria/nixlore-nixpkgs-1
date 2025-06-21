From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Sat, 21 Jun 2025 10:01:25 +0000
Message-ID: <412303.c2993497651@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2993497651
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another symptom of the thing where Hydra and other infra only evaluates in `x86_64-linux` to gather attribute paths. I don't know a particularly great solution other than "avoid `if darwin then pkg1 else pkg2` and get source builds working on Darwin". It shouldn't be too hard since we already build a Chromium as part of Qt WebEngine, but it is work.

I think in this case the most general hack would be to add Darwin to the Electron source package platform list, with the understanding that it won't actually build but will tell Hydra the right thing. That means that explicit builds of the source package wouldn't give a good error though, unfortunately.
