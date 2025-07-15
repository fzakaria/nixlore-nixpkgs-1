From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Tue, 15 Jul 2025 12:28:46 +0000
Message-ID: <425323.c3073409435@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3073409435
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lilithmoi Sorry I didn't make it clear, that's not a usual application patch! 😆 

That patch is on top of the actual `nixpkgs` repo, not the JDK source code. I think you could achieve something similar by making an overlay like @limwa suggested but change your `overrideAttrs` to `separateDebugInfo = false; __structuredAttrs = false;`, maybe?

The way I manage patches like this is by keeping my own clone of the `nixpkgs` repo that I reference in my flake and rebase all my changes onto `master` to update. That should be enough for temporary use, but for longer-term use you might find it easier to use the Jujutsu git-compatible VCS with an octopus merge (some people call it the "Megamerge" workflow); that's what I use when I have multiple PRs open so I can use all of them and keep them up-to-date.
