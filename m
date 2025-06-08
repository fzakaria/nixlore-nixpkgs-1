From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sun, 08 Jun 2025 08:57:47 +0000
Message-ID: <407920.c2953781271@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2953781271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After having thought about this for a while, I think we can just add to `pathsToLink` as mentioned above, this should be fine. `/share/postgresql/extension` is already a real directory and not symlinked, because this is where the extensions are "bundled" by `withPackages`. If, in theory, an extension would provide `timezonesets` or `tsearch_data` (not sure whether any do, ever) then it would "heal" itself as well, for those. So we can just force creating the directory there.

Did that. This makes Omnigres build. I still think that their build system should do better there, though.
