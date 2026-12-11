From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Fri, 11 Dec 2026 14:17:29 +0000
Message-ID: <599980.c7623311393@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7623311393
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I needed to reach for #533343 with `etc.overlay.enable` to handle the etc side of things.
> 
> And just to clarify, I do have this working locally. I'm not just guessing at what needs to be done. Though I know my setup isn't exactly in a default state. So if this change isn't worth it on its own, I'd understand.

Yeah, but even then you will still need more custom patches to actually get rid of the activation script. Most likely your systems still have one? Or do you call nixos-init straight from stc somehow?

I would like to get to a place where we can have (optional) bashless switching, but I don't think just stuffing everything into stc would necessarily be the right approach. That being said, I don't have a concrete design in mind for how we'd do user-configurable pre-switch checks then either.
