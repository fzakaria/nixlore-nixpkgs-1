From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lsp: add `ocamlformat-rpc` to `$PATH`
Date: Mon, 16 Jun 2025 10:29:05 +0000
Message-ID: <404965.c2976010318@nixpkgs.nixlore.dev>
In-Reply-To: <404965@nixpkgs.nixlore.dev>
References: <404965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404965#issuecomment-2976010318
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For users to not get warnings/errors in their editors. Upstream’s choice for how to deliver this warning makes it unavoidable & very annoying since for Vim-likes, this message prevents the editor from opening until the message is dismissed.

I think this should be discussed in ocaml-rpc. This seems like a UI problem and not a packaging problem.
I'd rephrase the root problem as: The Neovim plugin redirects ocaml-lsp logs to Vim messages, which is annoying.

> > last I checked the version of ocamlformat could change between projects and frequently did
>
> Yes. This is why this would be annoying, but perhaps the RPC version with its smaller scope doesn’t have the same issue ? Unsure as I have not used long enough to know the implications of a version upgrade process.

ocamlformat and ocamlformat-rpc are basically the same thing with a different interface and they have exactly the same versioning problem.
Could you try using this patch on a project that uses ocamlformat ? It seems to me that the extracted ocamlformat-rpc could interfere. The VS Code extension uses the rpc IIRC.
