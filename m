From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Thu, 04 Jul 2024 07:36:08 +0000
Message-ID: <324400.c2208311794@nixpkgs.nixlore.dev>
In-Reply-To: <324400@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#issuecomment-2208311794
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that makes sense now, thanks for all that.

> To clarify what's going on:
> 
>  * Programs built by LDC have references to LDC, even without `-g` or `-shared`.
> 
>  * Without `-g` or `-shared`, these references are all to source files in Phobos. I think they're coming from `__FILE__` instances in exception constructor default arguments.
> 

Yep I think so too, this was discussed in #288841
