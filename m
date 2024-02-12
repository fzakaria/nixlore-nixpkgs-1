From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 00:16:08 +0000
Message-ID: <284507.rc1485696190@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1485696190
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix

Comparing the current (`cdi:: { static :: AttrsOf JsonValue, dynamic :: ... }`) and previous (`cdi :: AttrsOf JsonValue`) layouts, I think the old flatter layout looked nicer. The ofborg issue with warnings is also maybe deeper than seems at first. With this PR, Nixpkgs provides two different branches of logic for nvidia in containers: the runtime wrappers, and dynamic CDI configuration. We're trying to capture this with the same flag, and even more (singularity &c).

So far, my thinking is that we could:
1. Rename all the `enableNvidia`s into `nvidia.runtime-wrappers.enable`s (docker and podman).
2. Update their description strings to explain they're subject for removal in one of the next releases in favour of `virtualisation.cdi`. Link the nvidia ctk service as an easy/hands-off way to generate a CDI configuration for nvidia (more or less an heir to `enableNvidia`).
3. Move the version checks into assertions. This way we don't guess the meaning of `enableNvidia`.
4. Recover the flat `virtualisation.cdi`.

I also now begin to realize, that no extra options or modules are necessary for the static CDI configuration of nvidia devices. There may be no generic static configuration that NixOS could provide (to fill in the hole left after `enableNvidia`) so it's on me/on the user to figure out how to do the static stuff.
