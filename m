From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonRelaxDepsHook` doesn't work for `pyproject.toml` constraints?
Date: Wed, 17 Jul 2024 15:29:51 +0000
Message-ID: <327941.c2233602043@nixpkgs.nixlore.dev>
In-Reply-To: <327941@nixpkgs.nixlore.dev>
References: <327941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327941#issuecomment-2233602043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
> those specified in `build-system`. If a package requires incompatible build
> time dependencies, they should be removed in `postPatch` through
> `substituteInPlace` or similar.

This is a limitation of modifying the metadata of the resulting wheel, where we can only account for runtime dependencies.
