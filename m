From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 20:32:24 +0000
Message-ID: <318712.c2176920483@nixpkgs.nixlore.dev>
In-Reply-To: <318712@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#issuecomment-2176920483
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address your questions:

> Do I need to somehow hide the internal functions more than just underscoring them?

Yes currently they would all get exposed, you have to put them into a let binding to make them truly internal. Take a look at https://github.com/NixOS/nixpkgs/blob/master/lib/fileset/default.nix#L103 as an example.

> Are the doc comments in the correct format (already existing files have different style)?

Some of them are some of them aren't, please take a look at the [example](https://github.com/nix-community/nixdoc?tab=readme-ov-file#example)

> Do I need to pull the ipv4 parser implementation to merge them together? https://github.com/NixOS/nixpkgs/pull/299409

no, we should keep them separate and preferably go for small prs, e.g. once the parser is fine merge this pr and then do another v6 one for cidr related functions.
