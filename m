From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Sat, 13 Jul 2024 09:58:40 +0000
Message-ID: <326345.c2226842336@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2226842336
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my mind the obvious place to put this would be straight in `fetchNuget` (which is defined in `make-nuget-deps/default.nix`). No existing hashes in deps files would change (I think we'll need the original hashes anyway for `fetchurl`?). I'd be relying on content-addressed derivations to short-circuit the "download from NuGet and remove signature file" work if you've built the package locally; I need to check that this does in fact short-circuit.
