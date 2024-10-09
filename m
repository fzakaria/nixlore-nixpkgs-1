From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Wed, 09 Oct 2024 11:00:41 +0000
Message-ID: <347354.c2402004681@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#issuecomment-2402004681
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > to allow using it as a dependency

> I didn't understand.

> Please don't add an application to `python-modules`.

`plover` is both a library and an application.  Previously it lived in `applications`, because we were only using it as an application; however, Plover plugins require `plover` as a library, so I moved it to `python-modules`.  Please refer to the [linked issue](https://github.com/NixOS/nixpkgs/issues/89341).

> If you want to add a plugin system, take a look at `poetry` and `nbqa`.

My approach here is very similar to `nbqa`'s, with the main difference that Plover plugins depend on `plover` as a library, so can't be dependencies of `plover` itself without causing a dependency cycle.  Instead, after building Plover, I build a Python environment with both Plover and the plugins available.

> We also recommend that you read the [python packaging guide](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines) carefully

Could you be more specific?  I think this adheres to most of those points.  I'll add `pyproject` support.

> and submit several small PRs, rather than putting a lot of changes into a single PR

I didn't think this was a lot of changes — it's just a few small packages and they're mostly interdependent :sweat_smile: I can break it down into some smaller PRs but they'll need to be merged in a specific order.
