From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Fri, 18 Oct 2024 09:04:13 +0000
Message-ID: <344216.c2421908490@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2421908490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should `<name>` be configured via parameter  `name` ?

This should be considered in the context of also having e.g. https://github.com/NixOS/nixpkgs/pull/218812/files, which is a laterally related but independent parameter. This is somewhat of a red herring though, because we have good reasons to prefer a different name name for other reasons.

Picking good names makes a big difference in the UX, as they're used over and over.
"Name" is not great because it can refer to any of:
- the default presentation of the placeholder in docs and diagnostics, `<name>`
- the module argument by the name of `name`
- now also: the setting that controls the placeholder
- potentially: the setting that controls the attribute name of the module argument

This means we have to often qualify the name of name, which requires more thinking than just having separate terms.
It'd be easier to just say `label` or `placeholder`
- separate term, no need to decide whether to qualify it when talking or thinking about it
- describes the purpose
- unambiguous (especially `placeholder`)
  - sometimes labels are key-value pairs, like https://github.com/NixOS/nixpkgs/issues/305741

Compare:
- `"name"` is the default name
- `"name"` is the default label
- `"name"` is the default placeholder

Compare:
- an attribute set type constructor has a name for documentation
  - carries too much weight, implying that they are unique in some imaginary namespace, which is not the case
- an attribute set type constructor has a label for documentation
  - similar to "name" but weaker implication
- an attribute set type constructor has a placeholder for documentation

I think `placeholder` is the best out of these three.

As for the other two points, I think @infinisil has more experience with type merging.
