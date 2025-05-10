From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lsp: add `ocamlformat-rpc` to `$PATH`
Date: Sat, 10 May 2025 09:03:42 +0000
Message-ID: <404965.c2868660854@nixpkgs.nixlore.dev>
In-Reply-To: <404965@nixpkgs.nixlore.dev>
References: <404965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404965#issuecomment-2868660854
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid

> I agree that splitting the outputs upstream would be a good idea but I don't think it solves the above problem anyway?

To be clear, the root problem is `ocamlformat-rpc` binary needs to be available to not have warnings/errors—& it must be separated from `ocamlformat` (where Nixpkgs couples `ocamlformat` + `ocamlformat-rpc` in the same `bin` from `ocamlPackages.ocamlformat`) else the LSP will indiscriminately  start formatting all code with the now-found-on-`$PATH` `ocamlformat`. The ‘hacky’ `runCommand` I presently have copies `ocamlformat-rpc` to a new, separate `bin/` to ‘deal’ with how the upstream LSP works.

> Should we really bundle it with the OCaml [LSP]?

For users to not get warnings/errors in their editors. Upstream’s choice for how to deliver this warning makes it unavoidable & very annoying since for Vim-likes, this message prevents the editor from opening until the message is dismissed. Since `ocamlformat-rpc` _is_ used for formatting code for hovering types & warning/error can’t be ignored, it is a true dependency for the experience as well as expected behavior. Not all project use or should be required to use `ocamlformat`.

Anecdotally, using this branch to overlay `ocamlPackages.ocaml-lsp` has allowed me to use `topiary` for formatting while avoiding the annoying LSP warning messages from my editor, `nvim`, on launch. I have yet to notice any issue since trialed at the current state.

> last I checked the version of ocamlformat could change between projects and frequently did

Yes. This is why this would be annoying, but perhaps the RPC version with its smaller scope doesn’t have the same issue? Unsure as I have not used long enough to know the implications of a version upgrade process.
