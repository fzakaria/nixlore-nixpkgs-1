From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Wed, 12 Jun 2024 11:20:04 +0000
Message-ID: <313152.c2162757858@nixpkgs.nixlore.dev>
In-Reply-To: <313152@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#issuecomment-2162757858
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth Any idea on how to make this work with finalAttrs? E.g.
> 
> ```nix
> jd-cli.overrideMavenAttrs (finalAttrs: old: rec {
> ...
> ```

I'm not 100% sure what it should mean, and while it could be done, the "architecture" - functions composed in sequence, but made overridable - does not make this easy, and requires that the logic to make that work have knowledge about all other relevant overriding functions, such as `overrideAttrs` or even others introduced via `passthru`.
For this reason I'm proposing to change the architecture in
- https://github.com/NixOS/nixpkgs/issues/273815

I'm sure you could make it work for limited use cases, e.g. initially not supporting `overrideMavenAttrs` after `overrideAttrs` has been called; I just think effort is better spent on solving the root of the problem.
