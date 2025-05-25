From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Sun, 25 May 2025 23:23:30 +0000
Message-ID: <401565.c2908150853@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908150853
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the conversation from: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106327182

> Demo with the example options: [gist.github.com/2xsaiko/383183236f8fffdc815e676da483bd6b](https://gist.github.com/2xsaiko/383183236f8fffdc815e676da483bd6b)
> 
> I see you already came up with most of the same structure as in this issue as well, nice! I've think I've already said somewhere above why I'm not a fan of the nested attrsets for sections (it's super ambiguous to parse for one), and I'm also not a fan of the functions in your third example for much of the same reasons as you already said. I think parsing the attrset names by delimiter is the best option for now. Most importantly it keeps the structure the same/flat.

IMO your approach here is using the module system to "type-tag" sections, so that your serialization function can later look for `x ? section`.

This is effectively the same as my _last_ example above in https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2839369089, except your "type tag" contains additional metadata `name` and `type`.

Personally, I'm fine with this design, but I'd want to:

1. rename the type tag to something less likely to conflict (e.g. `_section`)
2. rename the metadata options to names matching libconfuse & dovecot's upstream names ("section name" and "section title")

i.e. a section will look like:

```nix
{
  # freeform config

  # type tag
  _section.name = "namespace";
  _section.title = "inbox";
}
```

Outside of the module system, a `mkSection` function should be provided to create a type-tagged section. Inside the module system, auto-coercion is fine (but explicitly tagged definitions should still be supported).
