From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sat, 09 Nov 2024 13:40:13 +0000
Message-ID: <353513.c2466219910@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2466219910
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki: @GetPsyched  and I discussed a bunch of alternatives, and I'd be happy to get your input on it, too.

In a sense, keeping the checked-in file is a maximum-fidelity maximum-speed solution at the cost of file size and risk of merge conflicts. One possible trade for Git repo size against fidelity would be only guaranteeing stable URLs against the past two stable releases -- but that comes at the cost build time (as we'd have to fetch the release branches and run `nixos-render-docs` to extract identifiers and locations) and the requirement to keep the pointers to the release branches up to date. While we can make the checks optional and only enforce them in CI, we'd increase the contributor feedback cycle by a great deal.

I'd be glad if we found a solution that does the important things well.
