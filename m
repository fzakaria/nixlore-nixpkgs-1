From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Tue, 18 Feb 2025 21:09:02 +0000
Message-ID: <383163.c2666934247@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2666934247
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi One open question I had, is that it seems all downstream users of poco now need utf8proc as a dependency. At what point should this become part of the `propagatedBuildInputs`? I haven't been able to find any enlightening documentation on that topic yet, so I would love some advice.

The typical use case for `propagatedBuildInputs` is when a `.dev` output requires another `.dev` output. That could happen if `poco`'s public headers use public headers of `utf8string` or installed `poco`'s `.pc` file refers `utf8string` `.pc` files. I think it's a natural effect of fixed unbundling.
