From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Tue, 26 Nov 2024 15:25:35 +0000
Message-ID: <354451.c2501145216@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2501145216
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that they can make sense in conjunction sometimes: you want to enforce that nobody accidentally makes a reference leak, and there are also known references you want to remove to achieve that. If you strip references from every single file in the output, then the check can never break. But if it’s only one or two files it can be a sensible combination. Even if you’re stripping all references, maybe you’re worried about someone doing something in `postFixup` or something that undoes it? But generally it doesn’t make too much sense in that case, I think.

In the `calibre` case, if you used `disallowedReferences` without `removeReferencesTo`, the package build would fail. They strip the references from `$out/lib/calibre/calibre/plugins/podofo.so` because that’s what’s known to have such references; adding `disallowedReferences provides an assertion that more references don’t creep in through other files.

So I am only really concerned with packages that had `disallowedReferences` to express a property like “no trace of the bootstrap compiler remains in these outputs; the resulting OpenJDK does not encode references to the bootstrap tools”, and then get a sledgehammer `remove-references-to` applied that means that, were any such reference to creep in, we wouldn’t notice. AFAIK there’s only a couple of `ca-derivations` PRs that have been merged that did that, as that’s presumably the only motivation anyone has had to add these redundant commands, so those are my main concern.

I still don’t *fully* understand where the `ca-derivations` error comes from or why this stripping fixes it, but @trofi’s solution worries me a lot less :)
