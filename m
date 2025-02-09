From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sun, 09 Feb 2025 14:48:50 +0000
Message-ID: <370750.c2646337510@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646337510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess the general guideline should be here:

- If nuking any dangling symlinks, add code comments to explain why that's the right thing to do.
- If in doubt, disable the check via `dontCheckForBrokenSymlinks` temporarily to unbreak the build.
- When adding `dontCheckForBrokenSymlinks` still add a comment explaining what you've found out already, whether it's temporary or whether there's a really good reason to do it permanently etc.
- If you're not getting attention for the respective PR, comment here.
