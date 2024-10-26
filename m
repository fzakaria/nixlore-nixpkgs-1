From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 13:02:34 +0000
Message-ID: <351429.c2439575745@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439575745
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would result in Hydra running known‐insecure code with the protection of only the relatively porous Nix sandbox on Linux and no protection at all on Darwin. Given the huge potential for supply‐chain security attacks through a compromised builder, I don’t think that’s an acceptable risk.

I'd like to interpret this as: there are multiple dimensions in security and one of them means we must be really really strict about whether we can continue building the package - e.g. we have proof of a supply chain attack that tries to steal the hydra keys.

I'd like to invoke the ["common cause / special cause"](https://en.wikipedia.org/wiki/Common_cause_and_special_cause_(statistics)) distinction: a supply chain attack on hydra (that is discovered!) is a special cause, whereas regular security issues are common causes and warrant different - more streamlined - handling.
