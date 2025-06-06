From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: importNpmLock config hook fails because "cache mode is 'only-if-cached' but no cached response is available"
Date: Fri, 06 Jun 2025 21:56:57 +0000
Message-ID: <408720.c2950907278@nixpkgs.nixlore.dev>
In-Reply-To: <408720@nixpkgs.nixlore.dev>
References: <408720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408720#issuecomment-2950907278
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I observed the same symptom while trying to switch https://github.com/nix-community/authentik-nix/ to buildNpmPackage while trying to update to 2025.6.

Disclaimer: I don't know much about NPM internals.

My understanding is that the fetcher generates a cache which is essentially a bunch of cached requests against the registry. However it only caches the requests serving the tarballs for the locked dependencies.

For some reason, NPM tries to request e.g. https://registry.npmjs.org/@intlify%2fmessage-compiler though which seems to be a listing of available dependencies.

In authentik I ran into the same problem with the dependency `node_modules/docusaurus-theme-openapi-docs/node_modules/unist-util-visit`. Interestingly the entry got locked to 4.1.2 even though `node_modules/docusaurus-theme-openapi-docs` has listed `^5.0.0` in its `dependencies`. Maybe you have the same symptom in your lockfile?

cc @winterqt
