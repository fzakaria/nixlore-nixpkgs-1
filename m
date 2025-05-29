From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Thu, 29 May 2025 01:28:23 +0000
Message-ID: <373527.c2917972584@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2917972584
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm not sure if this PR as-is is a good idea, the motivation seems missing, and there is a good reason for not wanting to request code owners from parent folders: It allows somebody to delegate a part of a folder to somebody else, without needing to get pings for it, and I think such localised ownership is generally what we want. I'm also imagining that that's the reason GitHub's code owners works like this. And that leads me to another benefit: By reusing GitHub's logic, we benefit from free documentation (https://github.com/NixOS/nixpkgs/blob/a6a1e640c55d0320bd0dac2c11e05933e7643f36/ci/OWNERS#L8-L9) and expertise from those who know it already and don't need to learn something new.

I'm interested in seeing a more Nix-based approach though, in particular one where you can declare ownership of directories/files right next to those directories/files, so that people don't need to edit a single central owners file for that.
