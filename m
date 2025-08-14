From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Thu, 14 Aug 2025 12:55:42 +0000
Message-ID: <419255.c3188357510@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3188357510
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aorith is there a very good reason why you wouldn't use "--no-check"?

IMO the type checking does not have to happen in the nix-build. The user can do it on their machine if they so desire.

I asked the deno maintainers, and they don't plan to add the type files to the lockfile.

There are many different complicated edge cases associated with this and the required implementation is still error prone sometimes.

Just dropping support from type checking in this build helper would greatly reduce the fetching logic and reduce the the maintainance burden.
