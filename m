From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Thu, 07 Nov 2024 03:20:30 +0000
Message-ID: <353439.rc1831997894@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1831997894
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -2,242 +2,317 @@
> [...]
> +#### Accessing libutil headers {#sec-darwin-troubleshooting-libutil}
> 
> -  - If a package specifies a range of supported SDK versions _and_ a minimum supported version, assume the package is using availability checks to support the indicated minimum version. Add the highest supported SDK and a `darwinMinVersionHook` set to the minimum version supported by the upstream package.
> +Some packages only need to link `libutil.dylib`.
> +A link to the dylib for it is included in the SDK.
> +If a package needs the libutil headers, include `darwin.libutil` in your `buildInputs`.
> +The `darwin.libutil` package is not propagated by default because the headers are not included by default in the upstream SDK.
> +Adding them to the SDK confuses some packages and breaks their builds (e.g., Python).

There’s not a single package in the tree that wants `<libutil.h>` on Darwin other than Apple source releases, and in fact it seems like giving build systems `<libutil.h>` sometimes confuses them. I think we can elide this as more likely to lead people down blind alleys than to help, now that the PR to propagate the `darwin.libutil` library has been merged. (True, there’ll be a lag of a few weeks, but it’s not worth revising the documentation again.)
