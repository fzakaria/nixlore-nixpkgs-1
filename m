From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Sun, 20 Jul 2025 01:50:43 +0000
Message-ID: <385073.c3092687894@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3092687894
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concept seems reasonable.

> - We keep the docs build for all older versions up and link to those from a central place.

I don't think it'd be practical to try to teach infra how to build the docs for all versions of nixpkgs, past and future.

But if someone is willing to go through all the historic nixpkgs versions and build their docs and archive them somewhere, then we could host those archived docs artifacts indefinitely.

Saving an archive of the docs would then become part of the process for marking a release "unmaintained".

> - when we build the docs for release X, we take the source for release X - 1 as input as well.
> - for every change, we identify whether the respective file was present in release X - 1 already

Would this be baked into the build, or an overridable input only defined when deploying to production?

It doesn't seem ideal for an unstable derivation to have a dependency on the stable tree, but it could work and I don't see a simple alternative. It _is_ neat that we'd automatically de-duplicate the release notes.

If one of the fetchers supports a sparse checkout, then we could depend on stable's release notes directory without fetching the entire tree.

Either way, if we had a hard dependency, then we'd have to periodically bump the rev and hash for unstable's dependency on stable...

> - when a release turns EOL, we delete all change files that were included in that release's changelog from *future* branches only. Thus, when 24.11 is EOL, we delete the related change files from 25.05 and master.

Seems achievable, with some well thought out tooling and/or CI.
