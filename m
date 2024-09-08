From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Sun, 08 Sep 2024 19:42:14 +0000
Message-ID: <340202.c2336801523@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2336801523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krostar 

> However, I think that broader discussion might be better suited for another venue or PR.

I appreciate the thought, but I believe that would be impractical.
I hope you don't mind that some discussion about the design values of the module system takes place in this thread.

-----

@infinisil

> Yes the behavior changes, but I cannot imagine it actually _breaking_ anything.

When ignoring second order effects, this is probably true.
Specifically, a more permissive / presumptuous type allows module authors to not specify types for longer.
Also consider that a "successful" but wrong behavior tends to be harder for users to fix than an error message, so this will affect the user experience _when making a mistake_, which matters a lot.


> [`types.anything`] as a default type for `mkOption`.

For the reasons above, this would be bad.

> Nix is messy

Only if we make it messy. Do you want an ecosystem that improves, or an ecosystem that deteriorates?

------

I don't like the change in this PR, but I already have to advise against `types.anything` anyway, so not much changes for me.
If you feel strongly about this PR, I'll step aside.
Please just don't make the default type make more assumptions about how its arbitrary contents are allowed to merge (ie in future changes - not this).
