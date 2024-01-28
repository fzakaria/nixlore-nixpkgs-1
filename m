From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Sun, 28 Jan 2024 10:09:35 +0000
Message-ID: <275304.c1913542387@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-1913542387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, also building Stage 2 doesn't fix the problem according to my testing, maybe @domenkozar can confirm on https://github.com/NixOS/nixpkgs/pull/283773.

I looked into this a little bit and the problem seems that hadrian-based builds don't build `ghc-iserv` anymore, which leads to `Couldn't find a target code interpreter. Try with -fexternal-interpreter`. GHC 9.4 without hadrian was still building it and thus succeeds.

I think the logic in hadrian is kind of the same as before 853c1214855e07fdb44655868532b3b6245865d4 - the full platform is compared and not something like "can execute".
