From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Removing GHC 8.10
Date: Thu, 03 Oct 2024 19:50:33 +0000
Message-ID: <346214.c2392209010@nixpkgs.nixlore.dev>
In-Reply-To: <346214@nixpkgs.nixlore.dev>
References: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214#issuecomment-2392209010
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying what I said [on Matrix](https://matrix.to/#/!RbXGJhHMsnQcNIDFWN:nixos.org/$4fSMcBK9kyy69ZF8ydG7iMFxLhMXMTnHfJrFIaKeUZY?via=nixos.org&via=matrix.org&via=mozilla.org): `elm-instrument` and `elm-format` build on GHC 9.4 without modifications, and so pose no barrier to GHC 8.10 removal. (They would build with what looks like trivial import fixes on 9.6, too.)

`elmi-to-json` has dependencies that are broken on a newer GHC version, but there’s already an upstream issue about [known vulnerabilities in some of its dependencies](https://github.com/stoeffel/elmi-to-json/issues/48), so we probably shouldn’t be shipping it in its present state anyway (at least without `knownVulnerabilities`). I think it would be okay to expect someone to patch it for newer GHC versions and non‐vulnerable libraries or else remove it.
