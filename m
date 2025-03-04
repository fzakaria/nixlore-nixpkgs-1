From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Tue, 04 Mar 2025 23:20:32 +0000
Message-ID: <382125.c2699220588@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#issuecomment-2699220588
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, it seems like an enhancement that belongs to `pythonRelaxDepsHook`, since the `build-system` specification is essentially the same as the `dependency` specification in `pyproject.toml`.
>
> How about naming it as, say, `pyprojectRelaxDepsHook`, so that we could gradually replace the current `pythonRelaxDepsHook`?

I didn't add it there, because `pythonRelaxDepsHook` functions in a completely-different (and far more generic) way, by editing the wheel.

I don't think it would even be possible to manipulate (runtime) dependencies reliably by modifying `pyproject.toml`, since build systems might get deps metadata from different sections of the file, or from somewhere else entirely.

Thanks for the review though, and sorry for the late reply: I've been unfortunately rather ill.
