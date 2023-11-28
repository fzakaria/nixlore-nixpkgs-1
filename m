From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Tue, 28 Nov 2023 12:23:09 +0000
Message-ID: <327854.c2232713028@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232713028
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/248547 would fix this issue

Only partially, I believe. There's something fundamentally problematic with DT_RUNPATH's priority, and we'd still suffer e.g. from https://github.com/NixOS/nixpkgs/issues/287764, because apparently some distributions do set `LD_LIBRARY_PATH`

> `DT_RPATH`

[Is deprecated](https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1783082323) upstream. We should collect and summarize all of the issues we've been having with `DT_RUNPATH` and `LD_LIBRARY_PATH`, and open a ticket in glibc support.

> I don't think distros normally define $LD_LIBRARY_PATH by default. (Well, NixOS does.)

Just for future readers: at least in year 2023 (the quote is from 2016 and idk how it was back then) NixOS does not set `LD_LIBRARY_PATH`, not out of the box. Some of the wrappers in Nixpkgs do extend `LD_LIBRARY_PATH`, which is a different story.
