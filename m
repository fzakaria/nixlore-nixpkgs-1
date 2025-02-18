From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Tue, 18 Feb 2025 22:40:15 +0000
Message-ID: <383163.c2667083024@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2667083024
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The typical use case for `propagatedBuildInputs` is when a `.dev` output requires another `.dev` output. That could happen if `poco`'s public headers use public headers of `utf8string` or installed `poco`'s `.pc` file refers `utf8string` `.pc` files. I think it's a natural effect of fixed unbundling.
> 
> Looking at the dev derivation of poco I see that there are cmake files to find utf8proc:
> 
> ```shell
> ❯ rg utf8proc  /nix/store/67f3dgynfwmhj4a02l4zvvd4dlhmaf72-poco-1.14.1-dev/
> /nix/store/67f3dgynfwmhj4a02l4zvvd4dlhmaf72-poco-1.14.1-dev/lib/cmake/Poco/FindUtf8Proc.cmake
> 5:# Find utf8proc
> 20:#      UTF8PROC_INCLUDE_DIR - where to find utf8proc.h
> 21:#      UTF8PROC_LIBRARY     - the utf8proc library
> 39:    UTF8PROC_INCLUDE_DIR NAMES utf8proc.h DOC "The utf8proc include directory"
> 43:    UTF8PROC_LIBRARY NAMES utf8proc DOC "The utf8proc library"
> ```
> 
> I don't understand enough cmake however to deduce if that means all users of poco auto require this?
> 
> I'm also not quite sure if you say that this should mean utf8proc should be a propagated dependency?

`utf8proc` installs a single `utf8proc.h` header and `utf8proc` library.

Let's see if any headers are directly user by `poco`:

```
$ nix build github:NixOS/nixpkgs/pull/383163/merge#poco.dev

$ fgrep -R utf8proc.h result-dev/
result-dev/lib/cmake/Poco/FindUtf8Proc.cmake:#      UTF8PROC_INCLUDE_DIR - where to find utf8proc.h
result-dev/lib/cmake/Poco/FindUtf8Proc.cmake:    UTF8PROC_INCLUDE_DIR NAMES utf8proc.h DOC "The utf8proc include directory"
```

Looks like `poco` itself does not use it as is. But it installs `FindUtf8Proc.cmake` which other projects might use via `find_package(UTF8Proc)` (or something like that, my `cmake` is weak). If any of them does then adding `utf8proc` to `propagatedBuildInputs` sounds like a reasonable thing to do. It's a small depend anyway.

> For example `litebrowser` does not seem to require it? It may however get it propagated from another input. How would I find that out?

I would query the derivation graph:

```
$ nix-store --query --graph $(nix-instantiate -A litebrowser) |& fgrep utf8
```

Does not seem to contain `utf8proc` in the closure (it's against `nixpkgs/master`).
