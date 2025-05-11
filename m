From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link to breaking changes Discourse thread in PR template
Date: Sun, 11 May 2025 19:12:57 +0000
Message-ID: <406213.c2870056359@nixpkgs.nixlore.dev>
In-Reply-To: <406213@nixpkgs.nixlore.dev>
References: <406213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406213#issuecomment-2870056359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the thread will be uselessly noisy if every breaking change is posted there. On the other hand, perhaps it will become more useful with a more comprehensive view of breaking changes. Perhaps it will reveal that some things marked as breaking changes are in fact not: for example, "GIMP 3.0 available as `gimp3`" doesn't strike me as breaking. Maybe we will decide that some things, like "`xdragon` package has been renamed to `dragon-drop`", may not need posting (since `warnOnInstantiate` or `throw` in `pkgs/top-level/aliases.nix` will notify the affected users directly).

This makes me think that we should actually encode the release notes in a more structured format. So not as a plain markdown document, but as a `.nix` file, where each entry can have more metadata - for example something like `breaking = true|false`. Of course this could be more fine-grained, too - describing the kinds of *significant* changes that were made.

Once there is structure, we could build tooling. A simple tool could be a CI job posting to the Discourse thread when a certain type of change is merged.
