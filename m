From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 06:02:32 +0000
Message-ID: <290715.c2097512537@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097512537
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to vendor the lock file necessarily, or do generation. 
`buildNpmPackage` doesn't do either of those things. The way it works is by fetching a lock file individually first. The only thing you have to do is say what the hash is.  
It fetches the lock file individually first, gets the dependencies, and then fetches the entire repo in a new derivation.
The idea would be to have a `buildPnpmPackage` and a `buildYarnPackage`, as well as the current `buildNpmPackage` to fetch the lock file, call the parser for the correct language, fetch the dependencies with `fetchNpmRegistry`, and only then fetch the actual package.  
I think winter also has a buildYarnPackage pr somewhere that hasn't been merged yet since it's still in draft
