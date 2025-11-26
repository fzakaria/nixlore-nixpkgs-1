From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 26 Nov 2025 19:06:05 +0000
Message-ID: <394028.r3512175918@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#pullrequestreview-3512175918
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This module, even long before this PR here, has some fundamental issues.

To quote my co-maintainer on this[^1]:

> More design is needed before having policy and package options coexist properly in this module.

This module is in the odd position of doing too much already but also not enough.

It installs policies for multiple `chromium`-based browsers unconditionally, and now it's supposed to install the browsers itself too.

And `brave` should have never been added to this mess. It should have been its own module. We could argue the same for `google-chrome`.

They are all different browsers, they all expect different paths for their policies and their policies itself also differ in features.

This module is a mess, it always has been. But this PR isn't the solution, it only makes the mess worse. The blast radius of this is just very unfortunate.

We should focus on implementing #268834 for `brave` first, and then arguably do the same for `google-chrome`. There will be breaking changes, for sure. But moving `brave` and potentially `google-chrome` out of `programs.chromium` and into their own `programs.brave` and `programs.google-chrome` or whatever, is needed to solve on of the fundamental issues this module has.

Sorry if that's not what you wanted to hear.

Blocking.

[^1]: https://github.com/NixOS/nixpkgs/pull/334726
