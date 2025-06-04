From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Wed, 04 Jun 2025 23:38:25 +0000
Message-ID: <367739.c2941978115@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2941978115
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminded in https://github.com/NixOS/nixpkgs/pull/414087#discussion_r2127572254, I opt to bump this thread. we could benefit from having a nixpkgs-wide preferred solution rather than go back and forth during review.

New since this discussion stalled is https://github.com/NixOS/nixpkgs/pull/369506, there may also be other changes i'm not aware of.

The argument in https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2682787685 in favor of using `src.tag` is one of maintainability, but this could be achieved with a `homepage` and `changelog` test in CI. https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2844651906 takes it a step further and proposes more semantically meaningful outputs from `src` which I do find ergonomically appealing, and which would also enable nixpkgs to react to any changes to the urls treewide should github or any other forge choose to change them.

Personally I don't care very much between `${version}` and `${src.tag}`, broken fields in `meta` can usually be ignored when overriding packages locally thanks to lazy eval, and CI should anyway be made loud whenever a PR breaks the eval of any other package, which CI currently is not.

Here are some open PRs of interest:
* https://github.com/NixOS/nixpkgs/pull/370432
* https://github.com/NixOS/nixpkgs/pull/383154
* https://github.com/NixOS/nixpkgs/pull/294329
