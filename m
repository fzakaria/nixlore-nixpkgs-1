From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Mon, 29 Jan 2024 09:54:04 +0000
Message-ID: <284135.c1914337348@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1914337348
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka I reworked a bit the PR mentioned above (#283547) so that it can also deal properly with specialisations having different sort keys than their parent generations. This would also allow to control the fallback behaviour when using boot counting, since the specialisations will not necessarily be sorted right behind their parents anymore, but can be sorted separately (e.g. first all the top-level generations, and then all the specialisations).

When not setting a custom sort key for a specialisation, it inherits the sort key from its parent generation and we keep the current sorting behaviour.

Would it make sense to merge that PR first to introduce configurable sort keys, and then rebase this one on top? For this PR, I think we should then simply add a fixed suffix to determine what's the default entry (we add either `-default` or `-non-default` to every sort key). Like that, we can both have configurable sorting of entries and keep the functionality of this PR.

What do you think?
