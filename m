From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `fetchNpmDeps` recursively look into all `package-lock.json` files in a project's root directory?
Date: Tue, 18 Mar 2025 10:47:59 +0000
Message-ID: <390507.c2732657709@nixpkgs.nixlore.dev>
In-Reply-To: <390507@nixpkgs.nixlore.dev>
References: <390507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390507#issuecomment-2732657709
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [build script](https://github.com/zotero/zotero/blob/7.0.13/js-build/build.js?rgh-link-date=2025-03-17T22%3A50%3A39.000Z) calls [another script](https://github.com/zotero/zotero/blob/7.0.13/js-build/pdf-worker.js?rgh-link-date=2025-03-17T22%3A50%3A39.000Z#L36) which runs `npm ci` within pdf-worker.

Thanks for this info! I tried to trace that `npm ci` execution myself and failed to do that. 

> You probably have to write separate expressions for those subpackages and then copy the build result into the tree.

Indeed that's possible, and I might figure out a way to do that elegantly. I still think though that it'd be very nice if `fetchNpmDeps` would have descended to all directories containing a `package-lock.json` file.
