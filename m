From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true
Date: Tue, 11 Mar 2025 08:19:01 +0000
Message-ID: <388908.c2713110125@nixpkgs.nixlore.dev>
In-Reply-To: <388908@nixpkgs.nixlore.dev>
References: <388908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388908#issuecomment-2713110125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When `__structuredAttrs` is false, `propagatedUserEnvPkgs` is a space separated string. The output file `$out/nix-support/propagated-user-env-packages` is identical in both cases.

Ah, you're right... I only looked at how the arguments are passed... but those two functions literally do the separation by spaces that we then already have.. so in this specific case it does indeed not make a difference.
