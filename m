From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS Integration Tests: Enable again for darwin"
Date: Wed, 10 Apr 2024 20:26:37 +0000
Message-ID: <303187.c2048379209@nixpkgs.nixlore.dev>
In-Reply-To: <303187@nixpkgs.nixlore.dev>
References: <303187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303187#issuecomment-2048379209
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that your PR causes ofborg to be unable to evaluate Nixpkgs anymore :P

Unfortunately, there is nothing more than what I just edited into the body above. Here's a gist from an actual PR against Nixpkgs that ran into this: https://gist.github.com/GrahamcOfBorg/a5b0c39f39058d8995cf54f554f5aabf

I'm not opposed to your PR at all! I'd just like it to not break ofborg's ability to evaluate PRs against Nixpkgs :smile: 

(If you have more than 32GiB of RAM, you can reproduce the issue with the same command I put in the PR body, where `outpaths.nix` is https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix. If you don't start swapping hard, it should take about 10 minutes to complete.)
