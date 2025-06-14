From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: alias to librewolf
Date: Sat, 14 Jun 2025 15:34:14 +0000
Message-ID: <416711.c2972835732@nixpkgs.nixlore.dev>
In-Reply-To: <416711@nixpkgs.nixlore.dev>
References: <416711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416711#issuecomment-2972835732
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world, we'd have a "developer bin package" just intended for testing, but not actually exposed to users. E.g. wrapping the appimage, or reusing the package that is being removed here (based on patchelf). This would live in some flake of some LW maintainer, with some git automation to keep it as updated as possible (and structured in a way where it really does not need changes to the nix package definition). Then that could be used for testing, *without* actively risking user security.

Alternatively, we could slap the existing LW-bin with knownVulnerabilities highlighting its status as a development-only package, but that feels worse.

As to fixing LW source build: It is on my list, and i have talked with ohfp (upstream LW dev) about all the crimes our package currently does. I think i can do it, but i do not know when i will have the time for that.
