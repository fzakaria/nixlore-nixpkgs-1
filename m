From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:50:04 +0000
Message-ID: <263345.r1705966227@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#pullrequestreview-1705966227
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! this solution is way nicer to use than a vendor hash.

comments:

1. pub2nix still requires git hashes. But currently we have to specify a separate hash for every git dependency. Maybe it'd be better to have a single fixed-output derivation to get all the git dependencies and thus use only a single hash?  

2. Maybe add instructions to convert the pubspec.lock to json? Not sure when Nix would say that, though. And it's quite simple to do anyway.
