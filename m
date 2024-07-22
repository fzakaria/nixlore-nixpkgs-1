From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 04:12:59 +0000
Message-ID: <328272.c2242040879@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2242040879
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the R version and pushed it to this branch.

> By the way, I was having issues when trying out `jsonlite` because it always generated singleton lists instead of just the value I wanted... (e.g. the package name). Maybe I just don't understand R enough and it's very simple.

It's annoying but singletons have to be `unbox()`ed.

> Also, should we keep the current one line per package approach, or should we have each key on a different line. We no longer need a specific formatting to read the existing packages so it shouldn't be a problem either way. However if we keep the one line per package approach the usual pretty and non-pretty formatting of json will not be what we want. We'll have to do something, like what's already being done and work line-by-line.

There's no reason to keep the one line format since we have good JSON parsers available. I think the current keyed by name format is fine and easy to work with.
