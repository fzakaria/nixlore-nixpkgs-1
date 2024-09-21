From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Sat, 21 Sep 2024 20:03:24 +0000
Message-ID: <337030.c2365304731@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2365304731
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood instead of splitting packages per rid, couldn't we restructure `deps.nix` in such a way that it only gets what it needs from `dotnet-sdk.packages`?

Maybe something like making `fetchNuget` that is passed to `deps.nix` first look at `dotnet-sdk.packages` and only then falling back to nuget.org (or wherever the package is hosted on)?
With this we could even potentially expand it to look for any nugget in nixpkgs in the future
