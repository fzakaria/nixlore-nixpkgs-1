From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ammonite, avfs, httrack, nikto, xbase: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:18:53 +0000
Message-ID: <601270.r6312800904@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270#pullrequestreview-6312800904
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this, and for the comments explaining why each `bashNonInteractive` and `patchShebangs --build` is there. That made it easy to review.

I built all seven attributes (`ammonite_2_12`, `ammonite_2_13`, `ammonite_3_3`, `avfs`, `httrack`, `nikto`, `xbase`) on x86_64-linux, on both the merge base and this PR, and compared the outputs:

- file lists and runtime references are identical for every package
- every script shebang resolves to the same interpreter as before
- `bin/amm` is byte-identical for all three ammonite variants, and the install check passes
- `amm -c`, `avfs-config --libs`, `xbase64-config --libs` and `nikto -Version` run fine

I did not test cross-compilation.

A few small things, none of them blocking, so feel free to ignore:

- **nikto**: the two new attributes sit after `postPatch` with no blank line before `nativeBuildInputs`, while the other four files have them near the top with a blank line after.
- **avfs / xbase**: the `-config` script is patched in `postInstall` in one and `postFixup` in the other. Both work, it just might be nice to pick one.
- **avfs**: the comment lists `mountavfs`, `umountavfs` and the extfs scripts, but `davpass` and `ftppass` are covered by it too.
- A sentence of motivation or a link to a tracking issue in the PR description would help future readers.

Assisted-by: Claude Code (Claude Fable 5.2), reviewed and verified by me.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
