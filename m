From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octodns: use generic python param for withProviders
Date: Mon, 28 Apr 2025 16:25:52 +0000
Message-ID: <402307.c2835813745@nixpkgs.nixlore.dev>
In-Reply-To: <402307@nixpkgs.nixlore.dev>
References: <402307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402307#issuecomment-2835813745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, in that `python` is the correct reference within `python3Packages.callPackage`, but as an application this should be using `buildPythonApplication` and the generic `callPackage` instead.

The `octodns-providers` package set should then use `octodns.python.pkgs.callPackage` and that python should hold a `packageOverride` converting the application (`toPythonModule`) to a library for consumption by the plugins.

An example of that application <> plugin relationship can be seen at pretix/pretalx.

If you are not interested in doing that work I can create an issue from this post.
