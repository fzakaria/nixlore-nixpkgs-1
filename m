From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Tue, 18 Feb 2025 21:37:03 +0000
Message-ID: <383163.c2666981247@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2666981247
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The typical use case for `propagatedBuildInputs` is when a `.dev` output requires another `.dev` output. That could happen if `poco`'s public headers use public headers of `utf8string` or installed `poco`'s `.pc` file refers `utf8string` `.pc` files. I think it's a natural effect of fixed unbundling.

Looking at the dev derivation of poco I see that there are cmake files to find utf8proc:

```shell
❯ rg utf8proc  /nix/store/67f3dgynfwmhj4a02l4zvvd4dlhmaf72-poco-1.14.1-dev/
/nix/store/67f3dgynfwmhj4a02l4zvvd4dlhmaf72-poco-1.14.1-dev/lib/cmake/Poco/FindUtf8Proc.cmake
5:# Find utf8proc
20:#      UTF8PROC_INCLUDE_DIR - where to find utf8proc.h
21:#      UTF8PROC_LIBRARY     - the utf8proc library
39:    UTF8PROC_INCLUDE_DIR NAMES utf8proc.h DOC "The utf8proc include directory"
43:    UTF8PROC_LIBRARY NAMES utf8proc DOC "The utf8proc library"
```

I don't understand enough cmake however to deduce if that means all users of poco auto require this?

I'm also not quite sure if you say that this should mean utf8proc should be a propagated dependency? For example `litebrowser` does not seem to require it? It may however get it propagated from another input. How would I find that out?
