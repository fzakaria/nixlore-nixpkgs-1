From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Sun, 01 Dec 2024 06:17:56 +0000
Message-ID: <350654.c2509593457@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2509593457
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent some time trying to understand the issue. I think this is a regression in rust itself that does not respect the linker option set in `config.toml`, but I'm not sure. The configuration is there, it works everywhere BUT doctests.
I haven't found another place in nixpkgs that made use of that codepath to double check.



Second take on the fix: https://github.com/NixOS/nixpkgs/pull/360680
Not exactly the perfect solution, but the only one I could come up with.
