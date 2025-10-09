From: "fpf3" <fpf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 09 Oct 2025 14:35:35 +0000
Message-ID: <394444.c3386177797@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3386177797
X-GitHub-Login: fpf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because `"-DCMAKE_POLICY_VERSION_MINIMUM=3.5"` is not the pattern we should be doing to unbreak these from nixpkgs side. This CLI flag runs the risk of later _downgrading_ the cmake min version as defined by upstreams, if upstream happens to be updating to some higher version than we are forcing by CLI flag. As i have said before, patches are preferable because they will start failing once upstream adjusts their cmake scripts. See also #445447.

I understand the concern. Although it seems like it would apply to any minimum version you choose to enforce with a patch, I don't particularly have an issue with the decision to hold up that kind of change in code review. What I question is to force this change onto master with very little warning.

I will freely admit that I don't know much about nix governance, but don't we have designated package maintainers? Couldn't we have had hydra do a full build with cmake 4.x and generate a comprehensive list of everything that breaks, and then automatically open a bunch of issues assigned to people best equipped to deal with them? Couldn't all of that have happened without breaking everyone's systems for a few days?
