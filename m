From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Tue, 09 Apr 2024 16:06:09 +0000
Message-ID: <269586.c2045566262@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-2045566262
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, `nullAttrs` seems quite expensive, allocating another list and _n_ `nameValuePair` attrsets. I think I wrongly assumed `genAttrs` was a builtin.

We can optimise that later if necessary. In turn, an interface like `getOptionalAttrs <list> <attrs>` can fundamentally not be optimised further.

I'm really not convinced by the overall motivation for this function and would like to see `nullAttrs` instead as a dedicated way to turn a list into an attribute set.
