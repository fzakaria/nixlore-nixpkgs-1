From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 09:40:17 +0000
Message-ID: <417079.c2975835414@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#issuecomment-2975835414
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks pretty good. I'm not sure though how is hiding `-m pytest` necessary, or how is it related.

It is in fact not related. I hide them because the flags are displayed as "pytest flags," which I think should be "flags passed to pytest." Since `-m pytest` are passed to `python` to invoke `pytest`, they should not be listed as pytest flags.

> Also, have you checked whether this fixes the issue on some packages that currently e.g do a `cd $out` in `preCheck`?

I tried, but the internet connection in our lab is not stable enough for a long build.

Could someone help test `python3Packages.dtw-python` after this change?

@ofborg build python3Packages.dtw-python
