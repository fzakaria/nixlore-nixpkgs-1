From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Babeltrace updates and Python modules
Date: Fri, 02 Feb 2024 05:31:19 +0000
Message-ID: <285681.c1922860408@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-1922860408
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some options:
- Don't use `pkgs/by-name` and create something like `pkgs.babeltraceVersions` instead, alias the versions into `all-packages.nix`
- Create a babeltrace builder function like `pkgs.babeltraceFor`, then use `pkgs/by-name` for the individual versions, calling that function within
- Use `.override` on one version to define the other, then both can be in `pkgs/by-name`. Though this will give a messy .override forone of them, I don't recommend this!
- Use something like `inherit (callPackages ...) babeltrace babeltrace 2`

What all of these have in common is that the different versions are somehow linked together. Thete might be other ways of doing it though :)
