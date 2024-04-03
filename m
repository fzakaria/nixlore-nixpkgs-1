From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Wed, 03 Apr 2024 18:59:40 +0000
Message-ID: <297392.c2035366263@nixpkgs.nixlore.dev>
In-Reply-To: <297392@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#issuecomment-2035366263
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, pretty sure that's related to me having enabled content-addressed derivations. In some cases it appears outPaths contains a `null` in the findLog function (https://github.com/NixOS/hydra/blob/b676b08fac2fed7213fcdbf15c2df1e07c1c6f0d/src/lib/Hydra/Helper/Nix.pm#L180-L204). Then I get back a generic error from the perl frontend.

But seems unlikely to be an issue for others, and I guess everybody understands that ca-derivations is still quite experimental. So I'll investigate further but no need to block this PR, IMO.
