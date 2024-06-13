From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Thu, 13 Jun 2024 17:15:39 +0000
Message-ID: <318872.r2116434082@nixpkgs.nixlore.dev>
In-Reply-To: <318872@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#pullrequestreview-2116434082
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very neat! I think the reason this hasn't been done before is because it's a very non-conventional approach, and only works in very specific circumstances. E.g. it wouldn't work for directories, and it doesn't work when you need any post-processing on the output.

I can't see any reason this would break anything, the only problem could be that it makes eval too slow. Indeed, ofborg is reporting a [74% increase in eval time](https://github.com/NixOS/nixpkgs/pull/318872/checks?check_run_id=26143053438)! This could be a fluke though, so let's rerun

@ofborg eval
