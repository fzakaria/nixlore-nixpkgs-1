From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 07:18:39 +0000
Message-ID: <401565.c2908797287@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908797287
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more important thing is that we agree a flat attrset with whitespace in the attr-names is a better design than nested attrs, where the child attr-names are "section titles". I think I agree. But I'm interested to hear @jfly's thoughts too.

I agree that whitespace in the attr-names feels like the right choice here. It's effectively how libconfuse does things, so I'm not worried about an impedance mismatch.

> This could get confusing to users; “why is a section sometimes attrs-of-attrs and other times list-of-attrs?”

IIUC, there's just this fundamentally confusing thing about libconfuse:

1. Repeated titled sections get merged by `(name, title)`.
2. Repeated untitled sections do not get merged.

We don't need the ability to represent 1) in nix: we have our own robust merge tooling (the module system). We do need to be able to represent 2), however.

I think this is just a weirdness we cannot (and should not) hide from users. We can (and should) document the design decision clearly, though.

> (various thoughts about the underlying data structure to represent this)

I am not very comfortable with building something that cannot represent valid libconfuse configs. For example, libconfuse preserves the order of sections. I'm wary about not being able to represent that in nix (IIUC, if you want some config value that's an ordered list of structs, that's the only to do it with libconfuse).

That constraint might lead to a pretty awkward representation that would be uncomfortable to write by hand (or even query). My current thinking is that's just the nature of the beast, and we have to create helper functions for creating/merging/querying these things (and perhaps we can abstract some of this away with the module system).
