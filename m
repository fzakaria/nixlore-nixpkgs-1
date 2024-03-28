From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Thu, 28 Mar 2024 19:18:55 +0000
Message-ID: <280940.c2025936160@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-2025936160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately overrides of libraries aren't possible within the python package set. That would only be possible if `parsedmarc` was built with `buildPythonApplication` outside `python3Packages`.

The reason is that libraries propagate their dependencies, and they ultimately all end up in a single PYTHONPATH that only supports exactly one version of a python module. With overrides in libraries it would be too easy to end up with multiple different propagated module versions, which would make the package set unmaintainable.
