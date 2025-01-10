From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Fri, 10 Jan 2025 19:04:32 +0000
Message-ID: <372655.c2583632238@nixpkgs.nixlore.dev>
In-Reply-To: <372655@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2583632238
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * plpython is just an extension actually - can we treat it as such and compile it independently from the main package?
> 
> * if so, can we provide additional packages as part of the environment we're creating with `postgresql.withPackages`, which we then need to call for plpython anyway?

Or maybe.. if we can pull off building plpython separately, we could have *that* have a `withPackages` (for python).

So we'd do this in the end:

```nix
postgresql.withPackages (pgps: [ pgps.plpython3u.withPackages (pyps: [ pyps.base58 ]) ])
```

That would be :heart:
