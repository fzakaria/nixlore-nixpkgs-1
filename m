From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 16:30:53 +0000
Message-ID: <277994.c1877401471@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1877401471
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I do find [61 examples of the objectively worse `repo = finalAttrs.pname`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22repo%20%3D%20finalAttrs.pname%22&type=code).

They definitely should be fixed.

> Further, pushing it a bit far, e.g. interpolating every appearance of `pname` in `meta.{changelog,longDescription,homepage, downloadPage}` would be a really bad idea.
> 
> What about Bochs? Should we interpolate it like

Of course they shouldn't. As you said, don't make it a macro language, interpolating `pname` is no good. It's better to write distinct literals for `libfuse` and `llvm-org`.

My point is `repo = pname` is already an explicit way to say "here, (but may not be true for others), we have repo the same as pname", just like `repo = "name"` says "here, (but may not be true for others), this package is called `name`".

> Further, there are many other contexts in which we can't assume the URLs are case-insensitive.

I agree.
