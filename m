From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 18:42:22 +0000
Message-ID: <327651.c2234007113@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2234007113
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be mistaken, but 1 and 2 seem to be the same in practice?

Yeah, more or less.  It's just that `NUGET_FALLBACK_PACKAGES` only supports a single dir.

> They do seem like the best option considering that it's immutable and dotnet restore won't try to modify them,

Currently `nuget-to-nix` has to search through one package dir with a mix of built and downloaded packages, so in theory it would simplify that.

> Given that most projects don't have lockfiles at all, I don't think we'll be able to get rid of overriding the source with a directory full of nupkgs as it'll try to use online sources instead if we don't do it.

One thing I'm not sure of, and was going to test, is if we can do something like put empty files in place of the .nupkg files.  If it's only using the source to determine which versions are available, maybe that'll work?

Another crazier option might be to make a fake http source using a daemon?
