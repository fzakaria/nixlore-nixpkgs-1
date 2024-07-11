From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xkeyboardconfig: altwin:swap_ralt_rwin option not built or working
Date: Thu, 11 Jul 2024 06:20:13 +0000
Message-ID: <326154.c2222123889@nixpkgs.nixlore.dev>
In-Reply-To: <326154@nixpkgs.nixlore.dev>
References: <326154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326154#issuecomment-2222123889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like only `altwin:swap_alt_win` is publicly exposed – it invokes `altwin:swap_lalt_lwin` and `altwin:swap_ralt_rwin` but those are both private. Before the combined option was introduced, `altwin:swap_lalt_lwin` was public. But it was [decided](https://www.google.com/search?hl=en&q=cache:https%3A%2F%2Fbugs.freedesktop.org%2Fshow_bug.cgi%3Fid%3D57813) during [the change](https://salsa.debian.org/xorg-team/data/xkeyboard-config/-/commit/1a751933e080eceedb68004958620b5d923355b1) that the left-specific option is not necessary, and the newly added right-specific one has the same visibility.

You can open a PR upstream or work around it locally by creating a custom XKB rule as discussed in https://discourse.nixos.org/t/how-to-fix-f13-f24-keys/48847
