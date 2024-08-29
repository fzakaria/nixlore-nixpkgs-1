From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: add fof extensions
Date: Thu, 29 Aug 2024 07:48:41 +0000
Message-ID: <336044.c2316936282@nixpkgs.nixlore.dev>
In-Reply-To: <336044@nixpkgs.nixlore.dev>
References: <336044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336044#issuecomment-2316936282
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, since PHP has global name scope, we would need to ensure that all extensions use the same versions of dependencies as flarum and other extensions, which is generally a pain (see `node-modules.nix`). Or we could automatically rename all extensions dependencies (e.g. PHPStan does this), which would lead to duplication and possibly interoperability issues. 

So, in theory, it is solvable but it would be a lot of continuous work. Having each user maintain their local lockfile is a bit more work for users but it feels much more tractable.
