From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 13:17:26 +0000
Message-ID: <336994.c2308393058@nixpkgs.nixlore.dev>
In-Reply-To: <336994@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#issuecomment-2308393058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped for `grep -r '${postgresql' .` to get all direct references to the postgresql package and went through all of them. Everything that seemed to need a fix is in here, all the remaining references should be ok as is.

Except for `pgmodeler` (which will still build a while on darwin), I confirmed that all touched packages are in the same state as before #294504. Breaking in the same way, when they were before or passing, when they were before.

This is ready from my side.
