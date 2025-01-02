From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Thu, 02 Jan 2025 20:06:47 +0000
Message-ID: <370251.c2568309236@nixpkgs.nixlore.dev>
In-Reply-To: <370251@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#issuecomment-2568309236
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `boost.withPython`: Takes a `python` derivation as well and produces a `symlinkJoin`-style derivation containing a `boost-python` lib together with the rest of the boost libraries.

Is this a convenience, or actually required to deal with some build systems? I would prefer to skip it if the former.

I like the idea of splitting it. I wonder if it makes sense to scope it under `python3Packages` rather than passing a Python as an argument? But since this isn’t itself a Python library, I guess that might not make sense.

cc @natsukium as Python maintainer
