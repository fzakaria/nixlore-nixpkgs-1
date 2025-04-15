From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: Fix Darwin builds.
Date: Tue, 15 Apr 2025 20:17:46 +0000
Message-ID: <398755.c2807393787@nixpkgs.nixlore.dev>
In-Reply-To: <398755@nixpkgs.nixlore.dev>
References: <398755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398755#issuecomment-2807393787
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not actually sure what static linking brings for most Nix packages since we already have mechanisms like `buildInputs` to avoid issues with dynamically linked binaries having dependencies swapped from beneath them.

Given that Nix is able to safely get the benefits of static linking's stability and dynamic linking's re-use with dynamically linked binaries, it feels safe to remove to maintain higher parity between platforms.

Upstream likely does static linking ([Go flags in their Makefile](https://github.com/grafana/mimir/blob/510e4dd049a416aca7e0216dca7a3f8487607e4c/Makefile#L260-L264)) because they have to deal with these issues that are imposed by most other packaging mechanisms.
