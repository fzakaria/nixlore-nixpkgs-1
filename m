From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Wed, 23 Oct 2024 15:53:43 +0000
Message-ID: <350736.c2432707330@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2432707330
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It made the development easier (since it does have external dependencies, mostly the GitHub library) and means that the linting and type‐checking can be enforced. This caught a bunch of issues while I was working on it. Since it’s used in both OpenJDK and OpenJFX, the latter of which is now in `pkgs/by-name` and therefore cannot directly access files outside of its own directory, it has to be its own package anyway.

Note that all the actual code is in one file. (I admit that `pkgs/by-name/ni/nixpkgs-openjdk-updater/nixpkgs-openjdk-updater/src/nixpkgs_openjdk_updater/__init__.py` is an absurd filename, but it matches the conventions for both Nixpkgs and tooling for Python development and packaging, so I think it’s better to be absurd than to try and contort it to go against those.)
