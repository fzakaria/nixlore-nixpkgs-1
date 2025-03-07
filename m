From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 12:01:13 +0000
Message-ID: <387868.c2706276557@nixpkgs.nixlore.dev>
In-Reply-To: <387868@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#issuecomment-2706276557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too sure what the best approach would be but I can outline my use-case - I'm working with a private postgres extension that is build outside of the nix ecosystem and is installed via pg_tle. I want to run integration tests through nix which requires spinning up a postgres instance during the build process, which requires the pg_tle extension to be present.

Yeah, makes sense. You could always package this extension up for nix in a private overlay, but this wouldn't help for integration testing *with* pg_tle.

> If it's not suitable for nixpkgs I can close.

It is, no worries - as I said: non-blocking. All pg extensions are suitable for nixpkgs, imho.
