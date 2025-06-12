From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit: run post-install script
Date: Thu, 12 Jun 2025 10:20:45 +0000
Message-ID: <413622.c2966034814@nixpkgs.nixlore.dev>
In-Reply-To: <413622@nixpkgs.nixlore.dev>
References: <413622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413622#issuecomment-2966034814
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like loading this as shared_preload has been introduced in #186276, but I can't find any discussion about that. Probably wasn't needed from the start, so I'd say we just remove that. We still do `CREATE EXTENSION timescaledb_toolkit` which should be enough. I don't think the timescaledb_toolkit extension is actually one that needs to be preloaded.
