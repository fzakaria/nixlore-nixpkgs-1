From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia `withPackages` fails with packages outside of registry
Date: Sat, 13 Jan 2024 02:41:10 +0000
Message-ID: <279853.c1890266068@nixpkgs.nixlore.dev>
In-Reply-To: <279853@nixpkgs.nixlore.dev>
References: <279853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279853#issuecomment-1890266068
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could be solved by adding the necessary information from the `packageOverride` derivation to the registry if it doesn't exist in the General registry?

Hmm, that is likely what we'll have to do, because otherwise Julia would have to make network calls to get the dependency information for `CellFishing.jl`. This might add some additional IFD to the process.

This definitely makes sense as an enhancement issue. It'll take me a little while to get to it, but if you want it soon I can help point you towards implementing it.
