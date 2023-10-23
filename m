From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Mon, 23 Oct 2023 22:29:46 +0000
Message-ID: <262080.c1776123277@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776123277
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised I can do `git bisect --first-parent` to first find the PR merge commit which introduced the problem. That pointed to https://github.com/NixOS/nixpkgs/pull/260159 which included a glibc update https://github.com/NixOS/nixpkgs/pull/260159/commits/894988b6276a0185c0f36fdfd309bb1489d7813f which is the most likely culprit. I'm just checking it now.
