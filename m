From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 10 Feb 2025 14:27:22 +0000
Message-ID: <380691.rc1949162118@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1949010200@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1949010200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1949162118
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3833,9 +3833,6 @@
>    "updating-plugins-in-nixpkgs": [
>      "index.html#updating-plugins-in-nixpkgs"
>    ],
> -  "vim-out-of-tree-overlays": [
> -    "index.html#vim-out-of-tree-overlays"

Yes, sorry for the additional friction. :( There's [work planned until the next release](https://discourse.nixos.org/t/splitting-the-nixpkgs-and-nixos-manuals-into-pages/55466/10) to improve the DX on that front, step by step.

Since you remove the `vim-out-of-tree-overlays` identifier from the markdown source, that key must go away, but the location `index.html#vim-out-of-tree-overlays` must stay around so it can be converted into a redirect -- append it under the key that it's supposed to redirect to. If it's a new release notes entry, add an anchor to that entry in the markdown source (e.g. a bullet point `- []{#new-anchor} blabla`) and add the corresponding redirects key `new-anchor` which should have two entries:
1. the entry's current output location (the place where that content is rendered)
2. `index.html#vim-out-of-tree-overlays`

Those `redirects` helper commands in the docs shell environment are supposed to do that source manipulation for you, and clearly need more work.
