From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Tue, 03 Dec 2024 11:16:42 +0000
Message-ID: <359602.r2475346058@nixpkgs.nixlore.dev>
In-Reply-To: <359602@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#pullrequestreview-2475346058
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a couple more missing runtime deps:

- taler-terms-generator needs sphinx-build, pandoc, ...
- taler-helper-auditor-render.py needs jinja2

I don't know how to go about this -- it seems like each of these outuput files has to be individually taken care of, if we want them all to work.

Perhaps they should be split into different outputs, or different packages? Just speculating here.

> it's unclear if we should put much effort into scripts that might not be used

I would argue that we shouldn't put into $out things which are known-broken, without some kind of warning.

---
EDIT: OTOH, the problems existed before this PR, so I'm happy to see this as an incremental step.
