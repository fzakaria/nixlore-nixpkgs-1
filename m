From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 22:36:32 +0000
Message-ID: <271762.rc2453504249@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2452182846@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2452182846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453504249
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

I'd say under "backwards incompatibilities", because you are describing a breaking change that you _happen_ to have implemented a temporary compatibility layer for.

You'll note some other entries discuss their "compatibility layer" and if/when it'll be removed. There's more examples in the older release notes too.

In this case, you've written a compatibility layer that'll be removed in an unspecified future release, with a warning that'll start showing up during the 26.05 unstable cycle.

E.g, other entries:

> [...] The original attrs are available for compatibility as passthrus of `greetd`, but will emit a warning. They will be removed in future releases.

> `apptainer` and `singularity` deprecate the workaround of overriding `vendorHash` and related attributes via `<pkg>.override`, in favour of the unified overriding of the same group of attributes via `<pkg>.overrideAttrs`. The compatibility layer will be removed in future releases.

(Also, in [doc/release-notes/rl-2511.section.md](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) of course (i.e. the nixpkgs one, **not** the nixos one))
