From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang docs: remove "-s" and "-w" from the ldflags example
Date: Fri, 29 Dec 2023 20:26:37 +0000
Message-ID: <274503.c1872322299@nixpkgs.nixlore.dev>
In-Reply-To: <274503@nixpkgs.nixlore.dev>
References: <274503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274503#issuecomment-1872322299
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If it's needed then I feel that it should belong within `buildGoModule` as opposed to being specified per-package and in the documentation.
> 
> I don't disagree but the last time that I looked at this I found it wasn't quite as simple as I'd had hoped it would be: #177698.
> 
> I don't really care if these flags are included in the docs or not but at the moment I'm against removing these flags from packages and trying to enforce not adding them. I think it is likely that people will care more about binary size then they will about dontfixup/dontstrip not working.

Thank you for the follow-up and the merge. It ended up being pretty difficult for me to understand why delve wouldn't work even with `dontFixup`/`dontStrip` being true.

Just to make sure I understand:

1. The `strip` tools from `cctools` used in Darwin's `stdenv` is what is holding us back from a generic approach, where stripping is done in `stdenv`?
2. Moreover, the alternative of handling `"-s"` and `"-w"` in `buildGoModule` (to add them to `ldflags` based on `dontFixup`/`dontStrip`) breaks some packages?
