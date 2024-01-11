From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xsdata: 23.8 -> 24.1
Date: Thu, 11 Jan 2024 21:52:01 +0000
Message-ID: <280298.c1888027293@nixpkgs.nixlore.dev>
In-Reply-To: <280298@nixpkgs.nixlore.dev>
References: <280298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280298#issuecomment-1888027293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Your comment pointed me to a problem with this change:
https://github.com/tefra/xsdata/pull/892/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R51
Technically ruff is only an optional dependency installed with `xsdata[cli]`  Thus I should have added it to `passthru.optional-dependencies.cli`. It is however called using `subprocess.run()` rather than imported.
Ruff also does not have a public API: https://github.com/astral-sh/ruff/issues/659
So now the xsdata package is broken (because of a missing dependency) in case anyone uses its optional cli dependencies and the closure size is increased for no reason.
