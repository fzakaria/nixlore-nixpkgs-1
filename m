From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Thu, 29 May 2025 08:28:34 +0000
Message-ID: <411409.c2918696185@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2918696185
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, this example works fine. Because `virtual ./.` represents an empty directory, given that there are no files listed explicitly. Thus, the result is an empty directory as well: `virtual ./.`.

Strike that, this breaks and rightly so. I remember I wanted to add a check there, because `difference <virtual> <anything>` is not well defined. We would have to only allow real filesets as the first argument to difference. I can't remember finding any others that wouldn't work in principle.
