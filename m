From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Sat, 08 Feb 2025 14:32:17 +0000
Message-ID: <379188.c2645740530@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2645740530
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] the choice between "static" and "dynamic" in Nixpkgs is usually made in a "coarse-grained" manner.

This isn't a choice between "static" and "dynamic". There are only two options on Linux builds of Racket:
1. Static libraries with boot files, previously produced and now (with this pull request) restored.
2. No libraries nor boot files, the status quo since early January.

This is a choice between "libraries" and "no libraries". I really don't care at all whether they are static or dynamic, I just need them to exist. I don't need nor want to build all of Racket (or its dependencies) in "isStatic" mode. I just want this Nix package to produce a reusable library as it did for years until it was broken a month ago. I'm happy to do a little work to make that happen, but if it's not possible because Nix no longer allows packages to produce static libraries without being built in "isStatic" mode then the work I have to do might be to migrate away from Nix instead. Am I missing something?
