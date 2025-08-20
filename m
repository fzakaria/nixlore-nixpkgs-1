From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Wed, 20 Aug 2025 06:20:07 +0000
Message-ID: <406555.c3204345914@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3204345914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will work as long as these packages are only used as `buildInputs` or similar. But as soon as any code is trying to do anything `<pkg>.xxx` (which could just be something like `lib.getExe ...` or whatever), this will break. I tried in other cases and failed. `null` is not an option for a package set, imho - it would only work for single packages in very special cases.
