From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:12:34 +0000
Message-ID: <343376.c2364974031@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2364974031
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium is there a reason, why it **shouldn't** be available as a python package? (genuine)
All the other similar tools seem to provide both the top-level package and the python module.

If you want to install just a single tool without any of its optional dependencies, then the top level package makes perfect sense. But in any other situation, the `python-modules`-style package is much more convenient. For example, if you already have a custom python version in your closure (instead of the default `python3`) or if you want to install `nbqa` with some of its optional dependencies. With the `python-modules` package, you can just add it to the `withPackages` list, but with a top-level package, you have to override stuff.
