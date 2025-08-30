From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 30 Aug 2025 15:49:42 +0000
Message-ID: <351429.c3239360880@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-3239360880
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that's correct. We don't eval insecure packages. We'd need better eval to be able to keep doing that for insecure packages _without_ listing them as hydra-rebuilds and possibly also _without_ building them by default with nixpkgs-review, I'd say. I'm not opposed to that either, but it's not straight forward to implement.

I was wrong here. We *do* eval insecure packages and they are also listed in the rebuild counts. They are just not built by hydra. `nixpkgs-review` tries to build them but will fail without explicitly allowing insecure packages - IIRC, these are then listed as "broken" in its output.

So there are no eval regressions to assume for insecure-marked packages.
