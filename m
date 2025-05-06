From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/documentation: Can building man-cache be sped up?
Date: Tue, 06 May 2025 08:18:02 +0000
Message-ID: <384499.c2853667545@nixpkgs.nixlore.dev>
In-Reply-To: <384499@nixpkgs.nixlore.dev>
References: <384499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384499#issuecomment-2853667545
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without changing man-db; an idea could be to split the generation of the cache at the package level: one derivation per package, then merge all the caches. In this way adding a new package would only require building an extra derivation and doing the final merge step.

The format of the cache is a berkeley database, so there should be already tooling for doing this operation.
