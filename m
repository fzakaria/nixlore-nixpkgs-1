From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Wed, 25 Jun 2025 01:54:14 +0000
Message-ID: <418439.c3002337757@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-3002337757
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about denying setting `meta.mainProgram` when `config.checkMeta=true` if `outputBin == "dev"`?

It would force derivation authors have to address the silent footgun.
However it would also make `lib.getExe sdl2-compat.dev` not work: It should use the correct `dev` output due to `outputSpecified` but setting `meta.mainProgram` is denied.
