From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: 0.21.1 -> 0.22.2
Date: Wed, 31 Jan 2024 01:10:38 +0000
Message-ID: <284761.c1918182806@nixpkgs.nixlore.dev>
In-Reply-To: <284761@nixpkgs.nixlore.dev>
References: <284761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284761#issuecomment-1918182806
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am usually using nix-update to add those in a consistent style and to make it unlikely that I am missing them. It would be great if it would be doing that, too otherwise I probably miss them from time to time. 😅

`nix-update` adds `Changelog: ` to the commit message when `meta.changelog` is set, which is unfortunately missing from `bandwhich` as of right now.
I will add that to #285103 later-ish.

But please be aware that `git commit --amend` might still be needed from time to time if you use `nix-update`.

Specifically in this bump in this PR here, we went through a multitude of versions: `0.21.1 -> 0.22.0 -> 0.22.1 -> 0.22.2`.
`nix-update` isn't aware of all the versions in the middle and does one final eval for `meta.changelog` after everything has been updated (here: version `0.22.2`).
Meaning the arguably most important changelog, `0.22.0`, would be missing from the commit message entirely.

(Assuming the project does not maintain a changelog file (vast majority), where all changes of every version are kept indefinitely and instead uses git tags/github releases. This applies to most projects.)

Edit: whoops, `bandwhich` does have a `CHANGELOG.md`. Still, the vast majority of `meta.changelog`'s just point to release tags on `github.com`. 

Edit2: `bandwhich`'s `CHANGELOG.md` contains less information than the git tag 🫠
