From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 15:02:12 +0000
Message-ID: <333058.c2276050610@nixpkgs.nixlore.dev>
In-Reply-To: <333058@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#issuecomment-2276050610
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for the review.

What do you mean by...

> I think we should only do this if upstream depends on pyspnego[kerberos] rather than each individual package.

The packages that I changed *do* depend on `pyspnego[kerberos]` but, for some reason, their Nix dependencies were manually listing those specific dependencies instead of getting them from `pyspnego.optional-dependencies.kerberos`.
