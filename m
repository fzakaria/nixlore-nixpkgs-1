From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 18:44:49 +0000
Message-ID: <399404.c2839884898@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2839884898
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think pnp is supported ATM. Seems like the `packageLocation` fields are all pointing to the yarn cache, but the cache is discarded after the build.

You should somehow configure it to use `node-modules` nodeLinker. Not sure where/how you can do that, but I'll experiment a bit.

If you still want to use the .pnp.cjs method, you'd probably have to copy the cache as well. I have not tried this method yet.
