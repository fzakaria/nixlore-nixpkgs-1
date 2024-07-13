From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Sat, 13 Jul 2024 00:20:44 +0000
Message-ID: <326345.c2226564593@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2226564593
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it could be done in nuget-to-nix.  once the hash is locked there, there should be no need to check it again.  nuget-to-nix is going to need to figure out the deterministic hash of the package one way or another anyway.

It might work offline if it has embedded public keys.  I'm not sure how it works exactly.  I'm not sure it's even reliably checking signatures currently.  When I stripped the signatures I was able to build all of dotnet 8 VMR without any problem, but dotnet 9 complained about an invalid signature somewhere late in the build.
