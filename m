From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Sun, 20 Jul 2025 09:46:08 +0000
Message-ID: <385073.c3094400235@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3094400235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if someone is willing to go through all the historic nixpkgs versions and build their docs and archive them somewhere, then we could host those archived docs artifacts indefinitely.
> 
> Saving an archive of the docs would then become part of the process for marking a release "unmaintained".

Since we currently have all release notes in a single manual, it might be enough to only do this going forward - and keep the 25.05 manual as the oldest manual with all release notes up to that point.

> Would this be baked into the build, or an overridable input only defined when deploying to production?

I imagine this to only come into play when finally building for production - so yes, an overridable input. So when building the manual for local development or CI-purposes, this input would be empty, and all release note entries would be rendered.

> Either way, if we had a hard dependency, then we'd have to periodically bump the rev and hash for unstable's dependency on stable...

Yeah, I wouldn't want to pin this, but rather "bump both at the same time when deploying".
