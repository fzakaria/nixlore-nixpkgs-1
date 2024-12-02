From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.hvplot
Date: Mon, 02 Dec 2024 14:17:23 +0000
Message-ID: <360786.c2511664477@nixpkgs.nixlore.dev>
In-Reply-To: <360786@nixpkgs.nixlore.dev>
References: <360786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360786#issuecomment-2511664477
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst -- sorry, not entirely sure why that happened -- there was a segfault in the logs locally. GitHub complained that it was too long to embed into the issue, so I piped directly to `gh gist create` but didn't look through the final output carefully. I find that builds sometimes (inappropriately) succeed the second time if the failure is only in `checkPhase` (and if I don't specify `--rebuild`) -- perhaps that's the issue?. I also ran it through a "decolorizer" (https://github.com/NixOS/nix/pull/6911#issuecomment-2137707474), but I think that's unlikely to be the culprit. Seems to be fixed in the PR regardless.

Thanks @paparodeo -- glad you recognized that.
