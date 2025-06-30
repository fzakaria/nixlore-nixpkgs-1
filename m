From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 30 Jun 2025 11:06:12 +0000
Message-ID: <419255.c3018732826@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3018732826
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I've hit a snare with the importLock implementation.

Deno requires to know about some response headers of fetched files.

While you can use the curl flag `-D` to get the headers, to access the headers, they need to be added to $out, at which point the hash of the FOD changes and the hash of the lockfile can't be used anymore. This defeats the whole point of the importLock implementation. After all it's supposed to build everything just using the hashes in the lockfile, no need to specify a hash in the nix derivation.

This seems to be inevitable. It's imaginable to do this with a hack, by hard coding those headers in certain situations, since they are only required in rare cases, but there will probably be problems with that.

So I think it's not possible to do the importLock cleanly, which means I'm gonna stick to the approach which requires an explicit hash in the nix derivation.
