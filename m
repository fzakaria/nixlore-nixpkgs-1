From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qpsolvers: specify optional dependencies
Date: Wed, 07 Feb 2024 22:51:45 +0000
Message-ID: <287076.r1868945558@nixpkgs.nixlore.dev>
In-Reply-To: <287076@nixpkgs.nixlore.dev>
References: <287076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287076#pullrequestreview-1868945558
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks. the optional-dependencies bit seems more convoluted and copy / paste than it needs to be. before i closed my change i was looking to take an array of solvers, eg: `open_source_solvers` and generate the key / value pairs but needed more time to figure out how to generate an attribute set eg:

```nix
builtins.listToAttrs  (map (f: { name = f.pname; value = f; }) (with python3Packages; [ clarabel cvxopt ]))
```

but that just looked convoluted and using `f.pname` seemed wrong.

anyway, this change seems fine.

Reviewed-by: ghost <ghost@users.noreply.github.com>
