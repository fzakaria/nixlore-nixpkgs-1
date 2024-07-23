From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Tue, 23 Jul 2024 11:14:12 +0000
Message-ID: <328272.c2244957128@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2244957128
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a commit that removes the usage of `setkey` alltogether.

It also now orders elements according to the unescaped names, like the original script did.

Now the only "inconsistency", left is that the `depends` array is sorted by the escaped names, though I could change that, if that's better.
However changing the ordering will cause rebuilds, which I don't want to do in this PR.
So I'd only the codegen's code. 

Personally, I don't have a preference over using the escaped or unescaped names, but I think it should be the same everywhere.
