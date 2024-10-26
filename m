From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 15:01:07 +0000
Message-ID: <351429.c2439612405@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439612405
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think packages tagged with `knownVulnerabilities` mostly fall into 2 categories:
* things that are in a bad shape and either need to be fixed upstream (or, more rarely, need a nixpkgs maintainer with enough internal knowledge to handle a backport for the version we have on stable). One of the example I have in mind for this is `freeimage`.
* things for which we are not in position to evaluate because it will depend on the specific threat model of everybody. I think the most recent example of that is likely `libolm`.

I'm not sure if we should build the package in the first category, it often means that upstreams are not responsive/projects are not maintained anymore and we should remove them from the package set after some time, it is not going to be better if we wait.
