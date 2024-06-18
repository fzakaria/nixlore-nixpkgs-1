From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snicat: installs generic binary name (sc)
Date: Tue, 18 Jun 2024 20:13:38 +0000
Message-ID: <320831.c2176888363@nixpkgs.nixlore.dev>
In-Reply-To: <320831@nixpkgs.nixlore.dev>
References: <320831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320831#issuecomment-2176888363
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really sure how this type of "collission" is _usually_ handled in nixpkgs, but have some thoughts, in descending order of importance:

- The [snicat README](https://github.com/CTFd/snicat) consistently uses `sc`
- The [go release configuration](https://github.com/CTFd/snicat/blob/main/.goreleaser.yml#L9) specifies the binary name `sc`
- No other application in nixpkgs seem to supply an executable called `sc`, from checking `nix-locate --regex bin/sc$`
- Snicat approximates `nc` from the `netcat-openbsd`-package, and the goal is to be as quick and frictionless as possible, for example when solving a CTF challenge.

Is there one or more specific (potential) packages you have in mind, that might collide with `sc`?
If so, I can absolutely agree with you on the basis that this is a pretty obscure package and something else might be more important, but if not, I don't see a reason to take the canonical name of `sc` and arbitrarily change it to something less convenient, just out of principle.
