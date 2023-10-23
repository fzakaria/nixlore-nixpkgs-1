From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 23 Oct 2023 08:54:14 +0000
Message-ID: <262123.c1774725358@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1774725358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could work around it by doing `pyBin = "python${python.pythonVersion}";`

Eeeew.

> but then
> `#error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."`
> for some reason, even though

Can we just move all the python hooks out of `hooks` and into `pythonPackages` so they get spliced?  Otherwise we're going to keep having problems like this :(

Also I think the `with` statement at the top of `hooks/default.nix` is a huge footgun.
