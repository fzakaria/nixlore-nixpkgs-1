From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 09 Jul 2024 00:33:30 +0000
Message-ID: <325674.c2215772388@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2215772388
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a solution [I mentioned](https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2215442447) in the PR I ran into the error, but it doesn't clarify *why* this particular profile must not depend on `stateVersion`.

As I mentioned there, I see 2 issues with just shoving a higher-priority “default” into `macos-builder`
1. this creates a second place where a (slightly different) default value is defined; worse, that “new” default is not exposed in the documentation or in search.nixos.org, so users might have more trouble finding where it comes from
2. this still creates more of a barrier to depending on `stateVersion` (at least for modules which are enabled by default or in that profile)

Plus, this seems like a worse option as well for you, and everyone else maintaining that profile:
if means in every such case, cruft gets added to the profile, and over time it will become unclear what's actual related to the profile vs. what's there to work around `stateVersion` being ⊥

PS: to be clear, if there's an overriding reason why `macos-builder` *cannot* be dependant on `stateVersion`, then I guess we have no choice other than doing this... but it would still be better to document *why*
