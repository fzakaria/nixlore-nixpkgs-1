From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Thu, 28 Mar 2024 14:34:38 +0000
Message-ID: <299578.c2025365318@nixpkgs.nixlore.dev>
In-Reply-To: <299578@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#issuecomment-2025365318
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suppose I could add a new workflow which checks to make sure that the paths formatted by this PR are unchanged when the formatter is run again, but I'm not sure if that's something which is allowed.
> 
> A GitHub Actions workflow? Yeah I think that makes sense. IIUC there's a `--verify` option that we can make use of.
> 
> Perhaps the [NixOS/rfcs#166](https://github.com/NixOS/rfcs/pull/166) authors (cc @piegamesde @infinisil) might have input on how to enforce the new formatting standard in CI?

I would make a GIthub action workflow to just run the changed files in the PR through the formatter and if any `diff` arises after the run -> report to the PR and block it from merging (basically happens directly because this workflow would be unsuccessful).
