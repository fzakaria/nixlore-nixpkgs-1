From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 01:07:40 +0000
Message-ID: <401565.c2908241992@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908241992
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did think about naming it `_section`, but since this is not ever a key that appears in the dovecot config, I went with the more "NixOS option"-like name. Perhaps for this format it is more appropriate not to make it have a special meaning.

We would ideally end up coming to a common shared implementation, used by dovecot, libconfuse, and anything else that has a compatible config format.

So I think it's good to spend the extra time now to come up with a design that is fairly generic.

> I'd say it's primarily the first type (whitespace separation), because that's the intended use of it, and users shouldn't need to set the `section.*` options because they will be autoparsed. 

Perhaps, from the user's perspective. But from the serialiser's perspective it is a custom type with embedded metadata.

The semantics of whether the metadata comes from a submodule eval or a `mkSection` function aren't really too important for the underlying implementation.

That said, I don't see a reason why the serialiser couldn't support _both_. It could default to using attr-names with whitespace, but override that behaviour if tagged metadata is present.

The more important thing is that we agree a flat attrset with whitespace in the attr-names is a better design than nested attrs, where the child attr-names are "section titles". I think I agree. But I'm interested to hear @jfly's thoughts too.
