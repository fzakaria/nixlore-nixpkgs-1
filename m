From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs/redirects: implement mass move of identifiers
Date: Thu, 05 Jun 2025 11:52:46 +0000
Message-ID: <411426.c2943881940@nixpkgs.nixlore.dev>
In-Reply-To: <411426@nixpkgs.nixlore.dev>
References: <411426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411426#issuecomment-2943881940
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the general idea because it sure will be useful in the future if we were to split out big chunks to be rendered on one page, for example the library.
> 
> Implementation wise this primarily needs usage instructions, and we really shouldn't parse error messages, which is both ugly and brittle.
> 
> I understand this is just to show the principle for now, and I currently don't see exactly how we could elegantly split the "give me machine readable migration instructions" mode from human-readable mode elegantly. @alejandrosame any ideas?

@fricklerhandwerk This is what I've thought so far:

- Have a flag in `nrd` that sets it in "report" mode. The output in that mode wouldn't be the rendered files but a JSON with all the errors found. We would have to start using error codes to identify different cases for helper utilities like `redirects` to consume. This might be heavier on the refactoring side.

- With the current `nrd` implementation and error, add an extra argument for a socket/file to dump JSON instead of stderr. This will require mostly changes to error handling and display instead of a bigger refactor of `nrd` logic.
