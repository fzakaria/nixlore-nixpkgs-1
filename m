From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Tue, 16 Apr 2024 17:26:14 +0000
Message-ID: <304352.c2059584520@nixpkgs.nixlore.dev>
In-Reply-To: <304352@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#issuecomment-2059584520
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I'm not sure how to make that work; I can add `disallowedRequisites` to the generic builder, but then I don't have access to the `passthru.compiler` attribute. I can add a `ghc` argument with a default value, but then I can't access that in the override unless it's changed from the default due to https://github.com/NixOS/nix/issues/334

Maybe it could be made to work with some functor magic, but I wouldn't know how to wire it up robustly.
