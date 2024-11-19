From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Tue, 19 Nov 2024 08:15:05 +0000
Message-ID: <349360.c2484993772@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2484993772
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to do the minimum possible processing in the staging phase, to lower the possibility of messing something up in the implementation.

I see. That's reasonable but I also think unpacking a tarball is hard to get wrong. ([If you remember the command](https://xkcd.com/1168/))

> importCargoLock should also "suffer" from the same storage problem, since it doesn't use its internal FODs directly either

Indeed. Given that it has [more pressing issues](https://github.com/NixOS/nixpkgs/issues/327063), I don't think we should place much importance on it for sustainable use within Nixpkgs.

> This means that fetchCargoVendor should not be worsening the storage situation by much, compared to importCargoLock

You are right of course. This is merely a low-hanging fruit optimisation beyond the status quo.

I'll open a separate issue to discuss optimisations for `fetchCargoVendor`.
